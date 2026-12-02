// thm5_scan_core.h -- THM5-DIAG E1 static scan (lead THM5-DIAG, 2026-12-01). Lives OUTSIDE the frozen engines.
// Engine-agnostic driver logic, templated on an adapter `E` that exposes the frozen engine's own code:
//   E.n, E.p, E.K, E.yty, E.b0, E.nu, E.logCn            target constants (engine Data)
//   E.z(j), E.Gjj(j), E.gram(a,b)                        engine X'y, diag Gram, Gram entry (engine's sequential dot)
//   E.logprior(k)                                        engine log varpi(k)
//   E.F(S)    = engine logprior[|S|] + Scorer::score(S).logm      (thread-safe per call: one scorer per thread)
//   E.lg0(S)  = engine logprior[|S|] + Start::comp(S)
//   E.blk(j), E.pos(j), E.logr(b, code)                  engine start-law tables (comp = sum_b logr(b, code_b))
//   E.nb(j)   = engine neighbour list N(j)               E.orig(j) = 1-based original column index
// Every number written to the CSVs is an engine score (E.F / E.lg0), EXCEPT where a column is named *_fast: the fast
// columns come from a bordered-Cholesky update of the same target formula (used to rank all p nulls and to sum the
// addition odds over all nulls); their agreement with the engine is reported (fast_vs_engine.csv).
// Gibbs log-odds at phi (v3_engine.h l.113-132; v4 island_run.h lgphi): (1-phi) dF0 + phi dF1,
//   dF1 = F(S u j) - F(S \ j), dF0 = lg0(S u j) - lg0(S \ j).
#pragma once
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdint>
#include <functional>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
#include <omp.h>

namespace thm5 {

using Mdl = std::vector<int>;
inline Mdl sorted(Mdl S) { std::sort(S.begin(), S.end()); S.erase(std::unique(S.begin(), S.end()), S.end()); return S; }
inline Mdl with(const Mdl& S, int j) { Mdl T = S; T.insert(std::lower_bound(T.begin(), T.end(), j), j); return T; }
inline Mdl without(const Mdl& S, int j) { Mdl T = S; T.erase(std::lower_bound(T.begin(), T.end(), j)); return T; }
inline bool has(const Mdl& S, int j) { return std::binary_search(S.begin(), S.end(), j); }
inline double lse(const std::vector<double>& v) {
  double m = -INFINITY; for (double x : v) m = std::max(m, x);
  if (!std::isfinite(m)) return m;
  long double s = 0; for (double x : v) s += std::exp((long double)(x - m));
  return m + (double)std::log(s);
}

// Gram column cache: col[v][k] = G_{v,k} for all k (engine gram()). Built on demand, in parallel over k.
template <class E> struct GramCache {
  E& e; std::map<int, std::vector<double>> col;
  explicit GramCache(E& e_) : e(e_) {}
  const std::vector<double>& get(int v) {
    auto it = col.find(v);
    if (it != col.end()) return it->second;
    std::vector<double> c((size_t)e.p);
#pragma omp parallel for schedule(static)
    for (long k = 0; k < (long)e.p; ++k) c[k] = e.gram(v, (int)k);
    return col.emplace(v, std::move(c)).first->second;
  }
  void ensure(const Mdl& S) { for (int v : S) get(v); }
};

// Fast sweep: dF1_fast[k] = F(A u k) - F(A) for every k not in A (NaN for k in A or |A| >= K).
// Target formula (engine Scorer, Cholesky route): logm = logCn - 0.5(logdet H - logdet A) - nu log(2 b0 + Q),
// H = (n+1) G_S + I, A = G_S + I, Q = y'y - n z_S' H^{-1} z_S. Bordered Cholesky extension by one column.
template <class E> struct Sweep {
  std::vector<double> dF1;   // per k
  double logmA = 0;          // fast logm(A)
  int n_bad = 0;             // non-positive pivots (k collinear with A): dF1 = -inf
};
template <class E> Sweep<E> sweep_add(E& e, GramCache<E>& gc, const Mdl& A) {
  Sweep<E> out; const int k = (int)A.size(), p = e.p; const double n1 = e.n + 1.0;
  out.dF1.assign(p, NAN);
  if (k >= e.K) return out;
  std::vector<const double*> cols(k);
  for (int a = 0; a < k; ++a) cols[a] = gc.get(A[a]).data();
  // base factors
  std::vector<double> LH((size_t)k * k, 0), LA((size_t)k * k, 0), w(k);
  auto chol = [&](std::vector<double>& M) {
    for (int j = 0; j < k; ++j) {
      double d = M[j * k + j]; for (int t = 0; t < j; ++t) d -= M[j * k + t] * M[j * k + t];
      M[j * k + j] = std::sqrt(d);
      for (int i = j + 1; i < k; ++i) { double s = M[i * k + j]; for (int t = 0; t < j; ++t) s -= M[i * k + t] * M[j * k + t]; M[i * k + j] = s / M[j * k + j]; }
    }
  };
  for (int a = 0; a < k; ++a) for (int b = 0; b < k; ++b) {
    double g = cols[b][A[a]];
    LH[a * k + b] = n1 * g + (a == b); LA[a * k + b] = g + (a == b);
  }
  chol(LH); chol(LA);
  double ldH = 0, ldA = 0, quad = 0;
  for (int i = 0; i < k; ++i) {
    ldH += 2 * std::log(LH[i * k + i]); ldA += 2 * std::log(LA[i * k + i]);
    double s = e.z(A[i]); for (int t = 0; t < i; ++t) s -= LH[i * k + t] * w[t]; w[i] = s / LH[i * k + i]; quad += w[i] * w[i];
  }
  auto logm_of = [&](double ldh, double lda, double q) { double Q = e.yty - e.n * q; return e.logCn - 0.5 * (ldh - lda) - e.nu * std::log(2 * e.b0 + Q); };
  out.logmA = (k == 0) ? logm_of(0, 0, 0) : logm_of(ldH, ldA, quad);
  const double dprior = e.logprior(k + 1) - e.logprior(k);
  int bad = 0;
#pragma omp parallel reduction(+ : bad)
  {
    std::vector<double> l(k), m(k);
#pragma omp for schedule(static)
    for (long c = 0; c < (long)p; ++c) {
      if (has(A, (int)c)) continue;
      double lsum = 0, msum = 0, lw = 0;
      for (int i = 0; i < k; ++i) {
        double g = cols[i][c];
        double sh = n1 * g, sa = g;
        for (int t = 0; t < i; ++t) { sh -= LH[i * k + t] * l[t]; sa -= LA[i * k + t] * m[t]; }
        l[i] = sh / LH[i * k + i]; m[i] = sa / LA[i * k + i];
        lsum += l[i] * l[i]; msum += m[i] * m[i]; lw += l[i] * w[i];
      }
      double gcc = e.Gjj((int)c);
      double dH2 = n1 * gcc + 1.0 - lsum, dA2 = gcc + 1.0 - msum;
      if (!(dH2 > 0) || !(dA2 > 0)) { out.dF1[c] = -INFINITY; ++bad; continue; }
      double wk = (e.z((int)c) - lw) / std::sqrt(dH2);
      double lm = logm_of(ldH + std::log(dH2), ldA + std::log(dA2), quad + wk * wk);
      out.dF1[c] = dprior + lm - out.logmA;
    }
  }
  out.n_bad = bad;
  return out;
}

// dF0 for adding k to A (engine tables): dprior + logr(b, codeA_b | bit pos_k) - logr(b, codeA_b).
template <class E> struct D0Add {
  E& e; std::map<int, uint32_t> code; double dprior;
  D0Add(E& e_, const Mdl& A) : e(e_) { for (int j : A) code[e.blk(j)] |= (1u << e.pos(j)); dprior = e.logprior((int)A.size() + 1) - e.logprior((int)A.size()); }
  double operator()(int k) const {
    int b = e.blk(k); auto it = code.find(b); uint32_t c = it == code.end() ? 0u : it->second;
    double before = c ? e.logr(b, c) : 0.0;
    return dprior + e.logr(b, c | (1u << e.pos(k))) - before;
  }
};

struct Out {   // CSV writers
  std::string dir;
  std::map<std::string, FILE*> f;
  FILE* get(const std::string& name, const char* header) {
    auto it = f.find(name); if (it != f.end()) return it->second;
    FILE* fp = std::fopen((dir + "/" + name).c_str(), "w"); if (!fp) { std::perror(name.c_str()); std::exit(3); }
    std::fprintf(fp, "%s\n", header); f[name] = fp; return fp;
  }
  ~Out() { for (auto& [k, fp] : f) std::fclose(fp); }
};

template <class E> std::string ostr(E& e, const Mdl& S) {
  std::vector<int> o; for (int j : S) o.push_back(e.orig(j)); std::sort(o.begin(), o.end());
  std::string s; for (size_t i = 0; i < o.size(); ++i) s += (i ? ";" : "") + std::to_string(o[i]); return s;
}

struct Inputs {
  Mdl S0;                           // internal, sorted
  Mdl mode;                         // start mode (internal)
  std::vector<Mdl> ls0_models;      // centre, each move, (returned == last)
  std::vector<double> ls0_F_stored; // stored F of those (NaN if not stored)
  int pairs_top = 200, top = 20, odds_top = 20, pair_rebase_top = 20, pair_rebase_m = 5;
  double trap_window = 10.0; int two_move_cap = 3000;
  bool do_trap = true;
};

template <class E> struct Scan {
  E& e; Inputs in; Out out; GramCache<E> gc;
  std::vector<std::pair<double, double>> fast_check;   // (fast, engine) pairs
  Scan(E& e_, const Inputs& i, const std::string& dir) : e(e_), in(i), gc(e_) { out.dir = dir; }

  // engine F for a batch of models, parallel (adapter is thread-safe via per-thread scorers)
  std::vector<double> Fs(const std::vector<Mdl>& Ms) {
    std::vector<double> r(Ms.size());
#pragma omp parallel for schedule(dynamic, 16)
    for (long i = 0; i < (long)Ms.size(); ++i) r[i] = e.F(Ms[i]);
    return r;
  }
  std::vector<double> L0s(const std::vector<Mdl>& Ms) {
    std::vector<double> r(Ms.size());
#pragma omp parallel for schedule(dynamic, 16)
    for (long i = 0; i < (long)Ms.size(); ++i) r[i] = e.lg0(Ms[i]);
    return r;
  }
  bool truth(int j) const { return has(in.S0, j); }
  int miss(const Mdl& S) const { int m = 0; for (int j : in.S0) if (!has(S, j)) ++m; return m; }
  int add(const Mdl& S) const { int a = 0; for (int j : S) if (!truth(j)) ++a; return a; }

  // Item 3 at base A: top-`top` nulls (non-members, non-truths) by dF1 and by dF0, engine-rescored. Also returns the
  // fast sweep for reuse. Writes null_top.csv rows and a null_summary.csv row.
  Sweep<E> null_items(const std::string& base_id, const std::string& kind, const Mdl& A, double FA, double lg0A) {
    Sweep<E> sw = sweep_add(e, gc, A);
    D0Add<E> d0(e, A);
    const int p = e.p, T = in.top;
    // candidates: nulls only
    std::vector<int> byF; byF.reserve(4 * T);
    {   // top by fast dF1 (take 2T to absorb fast/engine reordering, rescore, keep T)
      std::vector<std::pair<double, int>> v; v.reserve(p);
      for (int c = 0; c < p; ++c) if (!has(A, c) && !truth(c) && !std::isnan(sw.dF1[c])) v.push_back({sw.dF1[c], c});
      size_t m = std::min(v.size(), (size_t)(2 * T));
      std::partial_sort(v.begin(), v.begin() + m, v.end(), [](auto& a, auto& b) { return a.first > b.first || (a.first == b.first && a.second < b.second); });
      for (size_t i = 0; i < m; ++i) byF.push_back(v[i].second);
    }
    // dF0 for all nulls; rank by dF0 desc, ties by fast dF1 desc, then index
    std::vector<double> D0(p, NAN);
#pragma omp parallel for schedule(static)
    for (long c = 0; c < (long)p; ++c) if (!has(A, (int)c) && !truth((int)c)) D0[c] = d0((int)c);
    std::vector<int> by0;
    long ties20 = 0; double d0_20 = NAN;
    {
      std::vector<int> idx; idx.reserve(p);
      for (int c = 0; c < p; ++c) if (!std::isnan(D0[c])) idx.push_back(c);
      size_t m = std::min(idx.size(), (size_t)T);
      auto cmp = [&](int a, int b) { if (D0[a] != D0[b]) return D0[a] > D0[b]; double fa = sw.dF1[a], fb = sw.dF1[b];
                                     if (fa != fb) return fa > fb; return a < b; };
      std::partial_sort(idx.begin(), idx.begin() + m, idx.end(), cmp);
      for (size_t i = 0; i < m; ++i) by0.push_back(idx[i]);
      if (m) { d0_20 = D0[by0.back()]; for (int c = 0; c < p; ++c) if (D0[c] == d0_20) ++ties20; }
    }
    // engine rescoring
    std::vector<Mdl> Ms; for (int c : byF) Ms.push_back(with(A, c)); for (int c : by0) Ms.push_back(with(A, c));
    auto Fv = Fs(Ms); auto Lv = L0s(Ms);
    std::vector<std::tuple<double, int, double, double>> rf;   // (dF1, k, dF0, fast)
    for (size_t i = 0; i < byF.size(); ++i) {
      rf.push_back({Fv[i] - FA, byF[i], Lv[i] - lg0A, sw.dF1[byF[i]]});
      fast_check.push_back({sw.dF1[byF[i]], Fv[i] - FA});
    }
    std::sort(rf.begin(), rf.end(), [](auto& a, auto& b) { return std::get<0>(a) > std::get<0>(b) || (std::get<0>(a) == std::get<0>(b) && std::get<1>(a) < std::get<1>(b)); });
    FILE* f = out.get("null_top.csv", "base_id,base_kind,rank_by,rank,k_orig,dF1,dF0,dF1_fast,k_neighbour_of_truth");
    auto nbtruth = [&](int c) { for (int t : in.S0) { auto nb = e.nb(t); if (std::find(nb.begin(), nb.end(), c) != nb.end()) return 1; } return 0; };
    for (int r = 0; r < std::min(T, (int)rf.size()); ++r) {
      auto& [d1, c, dd0, fa] = rf[r];
      std::fprintf(f, "%s,%s,dF1,%d,%d,%.12g,%.12g,%.12g,%d\n", base_id.c_str(), kind.c_str(), r + 1, e.orig(c), d1, dd0, fa, nbtruth(c));
    }
    for (size_t i = 0; i < by0.size(); ++i) {
      size_t q = byF.size() + i; int c = by0[i];
      double d1 = Fv[q] - FA, dd0 = Lv[q] - lg0A;
      fast_check.push_back({sw.dF1[c], d1});
      if (std::fabs(dd0 - D0[c]) > 1e-9) std::fprintf(stderr, "WARN dF0 table/engine mismatch %s k=%d %.12g %.12g\n", base_id.c_str(), c, D0[c], dd0);
      std::fprintf(f, "%s,%s,dF0,%zu,%d,%.12g,%.12g,%.12g,%d\n", base_id.c_str(), kind.c_str(), i + 1, e.orig(c), d1, dd0, sw.dF1[c], nbtruth(c));
    }
    // summary: best truth addition vs best null addition; logsumexp of dF1 over all nulls (fast)
    double bestT = -INFINITY, bestT0 = -INFINITY; int bestTj = -1;
    for (int t : in.S0) if (!has(A, t) && (int)A.size() < e.K) {
      double d1 = sw.dF1[t]; if (d1 > bestT) { bestT = d1; bestTj = t; }
    }
    if (bestTj >= 0) { (void)bestT0; }
    std::vector<double> nl; long npos = 0;
    for (int c = 0; c < p; ++c) if (!has(A, c) && !truth(c) && !std::isnan(sw.dF1[c])) { nl.push_back(sw.dF1[c]); if (sw.dF1[c] > 0) ++npos; }
    FILE* s = out.get("null_summary.csv", "base_id,base_kind,size,miss,add,members_orig,F,lg0,best_null_dF1,best_null_orig,best_null_dF0,best_null_by_dF0_dF0,dF0_rank20_value,dF0_ties_at_rank20,n_null_dF1_pos_fast,lse_null_dF1_fast,best_missing_truth_dF1_fast,best_missing_truth_orig,n_bad_pivots");
    std::fprintf(s, "%s,%s,%zu,%d,%d,%s,%.12g,%.12g,%.12g,%d,%.12g,%.12g,%.12g,%ld,%ld,%.12g,%.12g,%d,%d\n", base_id.c_str(), kind.c_str(), A.size(), miss(A), add(A),
                 ostr(e, A).c_str(), FA, lg0A, rf.empty() ? NAN : std::get<0>(rf[0]), rf.empty() ? -1 : e.orig(std::get<1>(rf[0])),
                 rf.empty() ? NAN : std::get<2>(rf[0]), by0.empty() ? NAN : Lv[byF.size()] - lg0A, d0_20, ties20, npos, lse(nl), bestT,
                 bestTj >= 0 ? e.orig(bestTj) : -1, sw.n_bad);
    return sw;
  }

  // truth moves at base A: add each missing truth, delete each member (engine); file `fname`
  void member_moves(const std::string& base_id, const std::string& kind, const Mdl& A, double FA, double lg0A, const char* fname) {
    std::vector<Mdl> Ms; std::vector<std::pair<int, int>> mv;   // (j, +1 add / -1 del)
    for (int t : in.S0) if (!has(A, t) && (int)A.size() < e.K) { Ms.push_back(with(A, t)); mv.push_back({t, 1}); }
    for (int j : A) { Ms.push_back(without(A, j)); mv.push_back({j, -1}); }
    auto Fv = Fs(Ms); auto Lv = L0s(Ms);
    FILE* f = out.get(fname, "base_id,base_kind,size,miss,add,j_orig,j_is_truth,move,dF1,dF0");
    for (size_t i = 0; i < Ms.size(); ++i) {
      int s = mv[i].second; double d1 = s > 0 ? Fv[i] - FA : FA - Fv[i], d0 = s > 0 ? Lv[i] - lg0A : lg0A - Lv[i];
      // dF1/dF0 are always F(S u j) - F(S \ j) (Gibbs convention), whichever way the move goes
      std::fprintf(f, "%s,%s,%zu,%d,%d,%d,%d,%s,%.12g,%.12g\n", base_id.c_str(), kind.c_str(), A.size(), miss(A), add(A), e.orig(mv[i].first),
                   (int)truth(mv[i].first), s > 0 ? "add" : "del", d1, d0);
    }
  }

  void run() {
    const int s0 = (int)in.S0.size(), p = e.p;
    gc.ensure(in.S0);
    // ---------------- items 1-3 on the lattice
    const uint32_t NA = 1u << s0;
    std::vector<Mdl> lat(NA);
    for (uint32_t m = 0; m < NA; ++m) { Mdl A; for (int i = 0; i < s0; ++i) if (m & (1u << i)) A.push_back(in.S0[i]); lat[m] = A; }
    auto FL = Fs(lat); auto LL = L0s(lat);
    {
      FILE* f = out.get("lattice.csv", "mask,size,miss,members_orig,F,lg0");
      for (uint32_t m = 0; m < NA; ++m) std::fprintf(f, "%u,%zu,%d,%s,%.12g,%.12g\n", m, lat[m].size(), s0 - (int)lat[m].size(), ostr(e, lat[m]).c_str(), FL[m], LL[m]);
      FILE* g = out.get("lattice_moves.csv", "mask,size,miss,j_orig,move,dF1,dF0");
      for (uint32_t m = 0; m < NA; ++m) for (int i = 0; i < s0; ++i) {
        uint32_t o = m ^ (1u << i); bool in_ = m & (1u << i);
        uint32_t up = in_ ? m : o, dn = in_ ? o : m;
        std::fprintf(g, "%u,%zu,%d,%d,%s,%.12g,%.12g\n", m, lat[m].size(), s0 - (int)lat[m].size(), e.orig(in.S0[i]), in_ ? "del" : "add", FL[up] - FL[dn], LL[up] - LL[dn]);
      }
      FILE* h = out.get("lattice_order.csv", "position,truth_orig");
      for (int i = 0; i < s0; ++i) std::fprintf(h, "%d,%d\n", i, e.orig(in.S0[i]));
    }
    std::fprintf(stderr, "[scan] lattice items 1-2 done (%u subsets)\n", NA);
    for (uint32_t m = 0; m < NA; ++m) {
      null_items("lat" + std::to_string(m), "lattice", lat[m], FL[m], LL[m]);
      if (m % 128 == 127) std::fprintf(stderr, "[scan] lattice item 3: %u/%u\n", m + 1, NA);
    }
    // ---------------- item 4 + Addendum B item 6 (odds) on S0 and S0 u {k}
    const Mdl& S0 = in.S0; const double F0 = FL[NA - 1], L0 = LL[NA - 1];
    Sweep<E> sw0 = sweep_add(e, gc, S0);
    std::vector<int> topF;   // engine-ranked top nulls by dF1 at S0 (from the 2T fast candidates, then top pairs_top)
    std::vector<int> topF200;
    {
      std::vector<std::pair<double, int>> v; for (int c = 0; c < p; ++c) if (!truth(c) && !std::isnan(sw0.dF1[c])) v.push_back({sw0.dF1[c], c});
      size_t m = std::min(v.size(), (size_t)(in.pairs_top + 50));
      std::partial_sort(v.begin(), v.begin() + m, v.end(), [](auto& a, auto& b) { return a.first > b.first || (a.first == b.first && a.second < b.second); });
      std::vector<Mdl> Ms; for (size_t i = 0; i < m; ++i) Ms.push_back(with(S0, v[i].second));
      auto Fv = Fs(Ms);
      std::vector<std::pair<double, int>> w; for (size_t i = 0; i < m; ++i) { w.push_back({Fv[i] - F0, v[i].second}); fast_check.push_back({v[i].first, Fv[i] - F0}); }
      std::sort(w.begin(), w.end(), [](auto& a, auto& b) { return a.first > b.first || (a.first == b.first && a.second < b.second); });
      for (int i = 0; i < std::min((int)w.size(), in.pairs_top); ++i) topF200.push_back(w[i].second);
      for (int i = 0; i < std::min((int)w.size(), in.top); ++i) topF.push_back(w[i].second);
    }
    std::vector<int> top0;   // top-20 by dF0 at S0 (ties by fast dF1)
    {
      D0Add<E> d0(e, S0); std::vector<int> idx; for (int c = 0; c < p; ++c) if (!truth(c)) idx.push_back(c);
      std::vector<double> D0(p, NAN); for (int c : idx) D0[c] = d0(c);
      size_t m = std::min(idx.size(), (size_t)in.top);
      std::partial_sort(idx.begin(), idx.begin() + m, idx.end(), [&](int a, int b) { if (D0[a] != D0[b]) return D0[a] > D0[b];
        if (sw0.dF1[a] != sw0.dF1[b]) return sw0.dF1[a] > sw0.dF1[b]; return a < b; });
      top0.assign(idx.begin(), idx.begin() + m);
    }
    std::vector<int> sup; for (int c : topF) sup.push_back(c); for (int c : top0) if (std::find(sup.begin(), sup.end(), c) == sup.end()) sup.push_back(c);
    member_moves("S0", "S0", S0, F0, L0, "superset_deletions.csv");
    // Addendum B item 6 at S0
    auto odds = [&](const std::string& id, const Mdl& A, double FA, const Sweep<E>& sw) {
      std::vector<double> v; double mx = -INFINITY; int arg = -1; long cnt = 0;
      for (int c = 0; c < p; ++c) if (!has(A, c) && !std::isnan(sw.dF1[c])) { v.push_back(sw.dF1[c]); ++cnt; if (sw.dF1[c] > mx) { mx = sw.dF1[c]; arg = c; } }
      double mx_eng = arg >= 0 ? e.F(with(A, arg)) - FA : NAN;
      // second-largest and count above thresholds
      long n_gt_m5 = 0, n_gt_m10 = 0; for (double x : v) { if (x > -5) ++n_gt_m5; if (x > -10) ++n_gt_m10; }
      FILE* f = out.get("addition_odds.csv", "base_id,size,members_orig,F,n_addable,log_sum_add_odds_fast,sum_add_odds_fast,max_term_log_fast,max_term_log_engine,max_term_orig,max_term_is_truth,n_terms_log_gt_m5,n_terms_log_gt_m10");
      double L = lse(v);
      std::fprintf(f, "%s,%zu,%s,%.12g,%ld,%.12g,%.12g,%.12g,%.12g,%d,%d,%ld,%ld\n", id.c_str(), A.size(), ostr(e, A).c_str(), FA, cnt, L, std::exp(L), mx, mx_eng,
                   arg >= 0 ? e.orig(arg) : -1, arg >= 0 ? (int)truth(arg) : 0, n_gt_m5, n_gt_m10);
      FILE* g = out.get("deletion_odds.csv", "base_id,j_orig,j_is_truth,log_del_odds,del_odds");
      std::vector<Mdl> Ms; for (int j : A) Ms.push_back(without(A, j));
      auto Fv = Fs(Ms);
      for (size_t i = 0; i < A.size(); ++i) std::fprintf(g, "%s,%d,%d,%.12g,%.12g\n", id.c_str(), e.orig(A[i]), (int)truth(A[i]), Fv[i] - FA, std::exp(Fv[i] - FA));
    };
    odds("S0", S0, F0, sw0);
    {
      std::vector<Mdl> Ms; for (int c : sup) Ms.push_back(with(S0, c));
      auto Fv = Fs(Ms); auto Lv = L0s(Ms);
      for (size_t i = 0; i < sup.size(); ++i) {
        std::string id = "S0+" + std::to_string(e.orig(sup[i]));
        member_moves(id, "S0+null", Ms[i], Fv[i], Lv[i], "superset_deletions.csv");
      }
      for (int i = 0; i < std::min((int)topF.size(), in.odds_top); ++i) {
        Mdl A = with(S0, topF[i]); double FA = e.F(A);
        gc.get(topF[i]);
        Sweep<E> sw = sweep_add(e, gc, A);
        odds("S0+" + std::to_string(e.orig(topF[i])), A, FA, sw);
      }
    }
    std::fprintf(stderr, "[scan] items 4, B6 done\n");
    // ---------------- Addendum A item 5: pairwise null interactions at S0
    {
      std::set<std::pair<int, int>> pairs;
      std::set<int> T200(topF200.begin(), topF200.end());
      for (int k : topF200) {
        for (int l : topF200) if (k < l) pairs.insert({k, l});
        for (int l : e.nb(k)) if (!truth(l) && l != k) pairs.insert({std::min(k, l), std::max(k, l)});
      }
      std::set<int> singles; for (auto& [k, l] : pairs) { singles.insert(k); singles.insert(l); }
      std::vector<int> sv(singles.begin(), singles.end());
      std::vector<Mdl> Ms; for (int k : sv) Ms.push_back(with(S0, k));
      auto Fs1 = Fs(Ms); std::map<int, double> d1; for (size_t i = 0; i < sv.size(); ++i) d1[sv[i]] = Fs1[i] - F0;
      std::vector<std::pair<int, int>> pv(pairs.begin(), pairs.end());
      std::vector<Mdl> Mp; for (auto& [k, l] : pv) Mp.push_back(with(with(S0, k), l));
      auto Fp = Fs(Mp);
      FILE* f = out.get("pair_interactions.csv", "base_id,k_orig,l_orig,I,dF1_k,dF1_l,dF1_pair,l_in_Nk,k_in_Nl,k_in_top200,l_in_top200");
      std::vector<std::tuple<double, int, int>> absI;
      for (size_t i = 0; i < pv.size(); ++i) {
        auto [k, l] = pv[i]; double I = Fp[i] - F0 - d1[k] - d1[l];
        auto nk = e.nb(k), nl = e.nb(l);
        bool lin = std::find(nk.begin(), nk.end(), l) != nk.end(), kin = std::find(nl.begin(), nl.end(), k) != nl.end();
        std::fprintf(f, "S0,%d,%d,%.12g,%.12g,%.12g,%.12g,%d,%d,%d,%d\n", e.orig(k), e.orig(l), I, d1[k], d1[l], Fp[i] - F0, (int)lin, (int)kin, (int)T200.count(k), (int)T200.count(l));
        absI.push_back({std::fabs(I), k, l});
      }
      std::sort(absI.begin(), absI.end(), [](auto& a, auto& b) { return std::get<0>(a) > std::get<0>(b); });
      int nre = std::min((int)absI.size(), in.pair_rebase_top);
      for (int mi = 0; mi < std::min((int)topF.size(), in.pair_rebase_m); ++mi) {
        int m = topF[mi]; Mdl B = with(S0, m); double FB = e.F(B);
        std::string id = "S0+" + std::to_string(e.orig(m));
        for (int r = 0; r < nre; ++r) {
          auto [a, k, l] = absI[r]; (void)a;
          if (k == m || l == m) { std::fprintf(f, "%s,%d,%d,NA,NA,NA,NA,NA,NA,NA,NA\n", id.c_str(), e.orig(k), e.orig(l)); continue; }
          double Fk = e.F(with(B, k)), Fl = e.F(with(B, l)), Fkl = e.F(with(with(B, k), l));
          auto nk = e.nb(k), nl = e.nb(l);
          bool lin = std::find(nk.begin(), nk.end(), l) != nk.end(), kin = std::find(nl.begin(), nl.end(), k) != nl.end();
          std::fprintf(f, "%s,%d,%d,%.12g,%.12g,%.12g,%.12g,%d,%d,%d,%d\n", id.c_str(), e.orig(k), e.orig(l), Fkl - Fk - Fl + FB, Fk - FB, Fl - FB, Fkl - FB, (int)lin, (int)kin, (int)T200.count(k), (int)T200.count(l));
        }
      }
      std::fprintf(stderr, "[scan] Addendum A item 5 done (%zu pairs)\n", pv.size());
    }
    // ---------------- start mode and LS0 path: items 1-3
    {
      std::vector<std::pair<std::string, Mdl>> bases;
      bases.push_back({"mode", in.mode});
      for (size_t i = 0; i < in.ls0_models.size(); ++i) bases.push_back({"ls0_" + std::to_string(i), in.ls0_models[i]});
      bases.push_back({"mode_cap_S0", [&] { Mdl A; for (int j : in.mode) if (truth(j)) A.push_back(j); return A; }()});
      FILE* f = out.get("ls0_path.csv", "base_id,size,miss,add,members_orig,F_engine,F_stored,abs_diff,lg0,move_from_prev");
      Mdl prev;
      for (auto& [id, A] : bases) {
        gc.ensure(A);
        double FA = e.F(A), LA_ = e.lg0(A);
        std::string mv = "";
        if (id.rfind("ls0_", 0) == 0) {
          size_t i = std::stoul(id.substr(4));
          if (i > 0) { std::vector<int> outv, inv; for (int j : prev) if (!has(A, j)) outv.push_back(j); for (int j : A) if (!has(prev, j)) inv.push_back(j);
            mv = outv.empty() ? "add" : inv.empty() ? "delete" : "swap"; for (int j : outv) mv += " -" + std::to_string(e.orig(j)); for (int j : inv) mv += " +" + std::to_string(e.orig(j)); }
          else mv = "centre";
          double Fs_ = i < in.ls0_F_stored.size() ? in.ls0_F_stored[i] : NAN;
          std::fprintf(f, "%s,%zu,%d,%d,%s,%.12g,%.12g,%.3g,%.12g,%s\n", id.c_str(), A.size(), miss(A), add(A), ostr(e, A).c_str(), FA, Fs_, std::fabs(FA - Fs_), LA_, mv.c_str());
          prev = A;
        } else std::fprintf(f, "%s,%zu,%d,%d,%s,%.12g,NA,NA,%.12g,%s\n", id.c_str(), A.size(), miss(A), add(A), ostr(e, A).c_str(), FA, LA_, id.c_str());
        null_items(id, id == "mode" ? "start_mode" : id == "mode_cap_S0" ? "mode_cap_S0" : "ls0_path", A, FA, LA_);
        member_moves(id, id, A, FA, LA_, "path_moves.csv");
      }
    }
    std::fprintf(stderr, "[scan] mode/LS0 path done\n");
    // ---------------- trap at the LS0 return T*
    if (in.do_trap && !in.ls0_models.empty()) trap(in.ls0_models.back());
    // ---------------- fast vs engine
    {
      double mx = 0; for (auto& [a, b] : fast_check) if (std::isfinite(a) && std::isfinite(b)) mx = std::max(mx, std::fabs(a - b));
      FILE* f = out.get("fast_vs_engine.csv", "n_compared,max_abs_diff");
      std::fprintf(f, "%zu,%.6g\n", fast_check.size(), mx);
    }
  }

  // All single flips and swaps from T within `trap_window` of F(T) (engine F), and a restricted two-move search.
  void trap(const Mdl& T) {
    const int p = e.p; const double FT = e.F(T), LT = e.lg0(T);
    gc.ensure(T);
    struct Mv { std::vector<int> out, in; double dF1 = 0, dF0 = 0, fast = 0; };
    std::vector<Mv> mv;
    // additions
    Sweep<E> sa = sweep_add(e, gc, T);
    for (int c = 0; c < p; ++c) if (!has(T, c) && sa.dF1[c] >= -in.trap_window - 0.5) mv.push_back({{}, {c}, 0, 0, sa.dF1[c]});
    // deletions
    for (int j : T) mv.push_back({{j}, {}, 0, 0, NAN});
    // swaps j -> c: F(T\j u c) - F(T) = [F(T\j) - F(T)] + sweep_{T\j}(c)
    for (int j : T) {
      Mdl Tm = without(T, j); double base = e.F(Tm) - FT;
      Sweep<E> s = sweep_add(e, gc, Tm);
      for (int c = 0; c < p; ++c) if (!has(T, c) && base + s.dF1[c] >= -in.trap_window - 0.5) mv.push_back({{j}, {c}, 0, 0, base + s.dF1[c]});
    }
    // truth-directed moves always included
    for (int t : in.S0) if (!has(T, t)) {
      bool seen = false; for (auto& m : mv) if (m.out.empty() && m.in.size() == 1 && m.in[0] == t) seen = true;
      if (!seen) mv.push_back({{}, {t}, 0, 0, sa.dF1[t]});
      for (int j : T) { bool s2 = false; for (auto& m : mv) if (m.out.size() == 1 && m.out[0] == j && m.in.size() == 1 && m.in[0] == t) s2 = true;
        if (!s2) mv.push_back({{j}, {t}, 0, 0, NAN}); }
    }
    auto apply = [&](const Mdl& S, const Mv& m) { Mdl R = S; for (int j : m.out) R = without(R, j); for (int j : m.in) R = with(R, j); return R; };
    std::vector<Mdl> Ms; for (auto& m : mv) Ms.push_back(apply(T, m));
    auto Fv = Fs(Ms); auto Lv = L0s(Ms);
    for (size_t i = 0; i < mv.size(); ++i) { mv[i].dF1 = Fv[i] - FT; mv[i].dF0 = Lv[i] - LT; if (std::isfinite(mv[i].fast)) fast_check.push_back({mv[i].fast, mv[i].dF1}); }
    std::vector<size_t> ord(mv.size()); std::iota(ord.begin(), ord.end(), 0);
    std::sort(ord.begin(), ord.end(), [&](size_t a, size_t b) { return mv[a].dF1 > mv[b].dF1; });
    FILE* f = out.get("trap_single_moves.csv", "T_members_orig,F_T,type,out_orig,in_orig,dF,dlg0,within_window,to_miss,to_add,truth_directed");
    auto vs = [&](const std::vector<int>& v) { std::string s; for (size_t i = 0; i < v.size(); ++i) s += (i ? ";" : "") + std::to_string(e.orig(v[i])); return s; };
    std::string Ts = ostr(e, T);
    long nwin = 0;
    for (size_t i : ord) {
      auto& m = mv[i]; bool win = m.dF1 >= -in.trap_window; if (win) ++nwin;
      bool td = false; for (int j : m.in) if (truth(j)) td = true;
      if (!win && !td) continue;
      Mdl R = Ms[i];
      std::fprintf(f, "%s,%.12g,%s,%s,%s,%.12g,%.12g,%d,%d,%d,%d\n", Ts.c_str(), FT, m.out.empty() ? "add" : m.in.empty() ? "delete" : "swap",
                   vs(m.out).c_str(), vs(m.in).c_str(), m.dF1, m.dF0, (int)win, miss(R), add(R), (int)td);
    }
    // two-move restricted search: moves with dF >= -window plus truth-directed moves; cap two_move_cap by dF
    std::vector<size_t> cand;
    for (size_t i : ord) { auto& m = mv[i]; bool td = false; for (int j : m.in) if (truth(j)) td = true;
      if ((m.dF1 >= -in.trap_window && (int)cand.size() < in.two_move_cap) || td) cand.push_back(i); }
    std::vector<std::pair<size_t, size_t>> pr;
    for (size_t a = 0; a < cand.size(); ++a) for (size_t b = a + 1; b < cand.size(); ++b) {
      auto& A = mv[cand[a]]; auto& B = mv[cand[b]];
      std::set<int> va(A.out.begin(), A.out.end()); va.insert(A.in.begin(), A.in.end());
      bool clash = false; for (int j : B.out) if (va.count(j)) clash = true; for (int j : B.in) if (va.count(j)) clash = true;
      if (!clash) pr.push_back({cand[a], cand[b]});
    }
    std::vector<double> F2(pr.size());
    std::vector<int> ok(pr.size(), 1);
#pragma omp parallel for schedule(dynamic, 256)
    for (long i = 0; i < (long)pr.size(); ++i) {
      Mdl R = apply(apply(T, mv[pr[i].first]), mv[pr[i].second]);
      if ((int)R.size() > e.K) { ok[i] = 0; F2[i] = -INFINITY; continue; }
      F2[i] = e.F(R);
    }
    std::vector<size_t> o2(pr.size()); std::iota(o2.begin(), o2.end(), 0);
    size_t keep = std::min(o2.size(), (size_t)200);
    std::partial_sort(o2.begin(), o2.begin() + keep, o2.end(), [&](size_t a, size_t b) { return F2[a] > F2[b]; });
    FILE* g = out.get("trap_two_moves.csv", "rank,move1,move2,result_orig,dF,to_miss,to_add,n_single_candidates,n_pairs");
    auto desc = [&](const Mv& m) { return std::string(m.out.empty() ? "add" : m.in.empty() ? "del" : "swap") + "[-" + vs(m.out) + "/+" + vs(m.in) + "]"; };
    for (size_t r = 0; r < keep; ++r) {
      size_t i = o2[r]; Mdl R = apply(apply(T, mv[pr[i].first]), mv[pr[i].second]);
      std::fprintf(g, "%zu,%s,%s,%s,%.12g,%d,%d,%zu,%zu\n", r + 1, desc(mv[pr[i].first]).c_str(), desc(mv[pr[i].second]).c_str(), ostr(e, R).c_str(), F2[i] - FT, miss(R), add(R), cand.size(), pr.size());
    }
    FILE* h = out.get("trap_summary.csv", "T_members_orig,size,miss,add,F_T,lg0_T,n_single_moves_scored,n_within_window,best_single_dF,best_single,n_two_move_candidates,n_two_move_pairs,best_two_move_dF,best_two_move_result");
    size_t b1 = ord.empty() ? 0 : ord[0];
    std::fprintf(h, "%s,%zu,%d,%d,%.12g,%.12g,%zu,%ld,%.12g,%s,%zu,%zu,%.12g,%s\n", Ts.c_str(), T.size(), miss(T), add(T), FT, LT, mv.size(), nwin,
                 ord.empty() ? NAN : mv[b1].dF1, ord.empty() ? "" : desc(mv[b1]).c_str(), cand.size(), pr.size(),
                 keep ? F2[o2[0]] - FT : NAN, keep ? ostr(e, apply(apply(T, mv[pr[o2[0]].first]), mv[pr[o2[0]].second])).c_str() : "");
    std::fprintf(stderr, "[scan] trap done: %zu single moves, %ld within window, %zu pairs\n", mv.size(), nwin, pr.size());
  }
};

}  // namespace thm5
