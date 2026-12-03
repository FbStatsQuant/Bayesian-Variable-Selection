// feas_bench.cpp -- P1M feasibility micro-benchmarks (Owls, 2026-11-15). Stand-alone; nothing here is engine code.
// Reference arithmetic: v3::Scorer::try_chol(S, from_X = true) from a COPY of the core headers (core_copy/).
//
// modes:
//   bw     <GB> <threads>                         sequential read bandwidth (sum of doubles)
//   perm   <p> <reps>                             Fisher-Yates order + inverse permutation, one thread
//   direct <p> <threads> <steps_per_thread> <kx>  particle-major Gram-free Gibbs step, random column order
//   batch  <p> <threads> <G> <kx> <div> <variant> <Bk> [frac]
//          label-major kernel: G supports, kx extra members each (base = 5 truths unless div = 1: all random),
//          variant 0 = bit form (sorted-prefix reuse, scalar glibc log/exp), 1 = bit-form arithmetic + libmvec log/exp,
//          2 = class-A bordered update + libmvec. Bk = labels per tile. frac = share of tiles processed (default 1).
#include "core_copy/v3_score.h"
#include <immintrin.h>
#include <omp.h>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <numeric>

extern "C" __m512d _ZGVeN8v_log(__m512d);
extern "C" __m512d _ZGVeN8v_exp(__m512d);

using v3::Data; using v3::Scorer; using v3::ScoreOut;
typedef __m512d vd;
static inline vd bc(double x) { return _mm512_set1_pd(x); }
static double now() { return omp_get_wtime(); }
static const int KM = 8;   // max support size handled by the vector paths

struct Rng { v3::Xoshiro256ss g; double u() { return g.uniform(); }
  double norm() { double a = u(), b = u(); if (a < 1e-300) a = 1e-300; return std::sqrt(-2 * std::log(a)) * std::cos(2 * M_PI * b); } };

static std::vector<int> truth;
static std::vector<double> diagG;  // G_jj by the sequential sum (bits of the Gram diagonal)
static std::vector<double> logr1;   // log r of the singleton {j} (stand-in for the block-table entry)

// AR(0.6) columns (restarted every 1024 columns so that generation is parallel), standardised as M 4.4
// (mean 0, sample sd 1). y = X_S0 beta + eps, standardised.
static void make_data(Data& D, int n, int p, int threads) {
  D.n = n; D.p = p; D.K = std::min(p, n / 2); D.W = v3::nwords(p);
  D.X.resize((size_t)n * p);
  const int CH = 1024;
  #pragma omp parallel for schedule(dynamic, 4) num_threads(threads)
  for (int c0 = 0; c0 < p; c0 += CH) {
    Rng r; r.g.seed_stream(12345, (uint64_t)c0 + 1);
    std::vector<double> prev(n, 0.0);
    for (int j = c0; j < std::min(p, c0 + CH); ++j) {
      double* x = &D.X[(size_t)j * n];
      for (int i = 0; i < n; ++i) { double e = r.norm(); x[i] = (j == c0) ? e : 0.6 * prev[i] + 0.8 * e; prev[i] = x[i]; }
      double m = 0; for (int i = 0; i < n; ++i) m += x[i]; m /= n;
      double s = 0; for (int i = 0; i < n; ++i) { x[i] -= m; s += x[i] * x[i]; }
      s = std::sqrt(s / (n - 1)); for (int i = 0; i < n; ++i) x[i] /= s;
    }
  }
  truth.clear(); for (int k = 1; k <= 5; ++k) truth.push_back((int)std::floor((k - 0.5) * p / 5));
  const double beta[5] = {1.0, -0.8, 0.9, -0.7, 0.6};
  Rng r; r.g.seed_stream(777, 0);
  D.y.assign(n, 0.0);
  for (int i = 0; i < n; ++i) { double v = r.norm(); for (int k = 0; k < 5; ++k) v += beta[k] * D.col(truth[k])[i]; D.y[i] = v; }
  { double m = 0; for (double v : D.y) m += v; m /= n; double s = 0; for (double& v : D.y) { v -= m; s += v * v; }
    s = std::sqrt(s / (n - 1)); for (double& v : D.y) v /= s; }
  D.z.assign(p, 0.0); diagG.assign(p, 0.0);
  #pragma omp parallel for num_threads(threads)
  for (int a = 0; a < p; ++a) { const double* xa = D.col(a); double s = 0, g = 0; for (int i = 0; i < n; ++i) { s += xa[i] * D.y[i]; g += xa[i] * xa[i]; } D.z[a] = s; diagG[a] = g; }
  D.yty = 0; for (int i = 0; i < n; ++i) D.yty += D.y[i] * D.y[i];
  D.nu = D.a0 + n / 2.0;
  D.logCn = D.a0 * std::log(2 * D.b0) + std::lgamma(D.a0 + n / 2.0) - (n / 2.0) * std::log(M_PI) - std::lgamma(D.a0);
  D.logm0 = D.logCn - D.nu * std::log(2 * D.b0 + D.yty);
  D.logw.assign(D.K + 1, 0.0); std::vector<double> terms(D.K + 1);
  for (int k = 0; k <= D.K; ++k) { D.logw[k] = -M_LN2 - v3::lchoose_d(2.0 * p - 1.0, k); terms[k] = v3::lchoose_d((double)p, k) + D.logw[k]; }
  D.logWK = v3::log_sum_exp(terms);
  D.logprior.assign(D.K + 1, 0.0); for (int k = 0; k <= D.K; ++k) D.logprior[k] = D.logw[k] - D.logWK;
  logr1.assign(p, 0.0);
  #pragma omp parallel num_threads(threads)
  { Scorer sc(&D); std::vector<double> LH; std::vector<int> S(1);
    #pragma omp for
    for (int j = 0; j < p; ++j) { S[0] = j; ScoreOut o; sc.try_chol(S, true, o, LH); logr1[j] = o.logm - D.logm0; } }
}
static double ref_logm(Scorer& sc, const std::vector<int>& S) { ScoreOut o; std::vector<double> LH; if (!sc.try_chol(S, true, o, LH)) return NAN; return o.logm; }

// ------------------------------------------------------------------------------------------------------------
// Support cache: everything about S that the flip scores reuse.
// ------------------------------------------------------------------------------------------------------------
struct Support {
  int k = 0; int mem[KM]; int arow[KM];
  double MH[KM][KM], MA[KM][KM], LH[KM][KM], LA[KM][KM];
  double zS[KM], wH[KM];                  // forward solve L_H w = z_S
  double preH[KM + 1], preA[KM + 1], preQ[KM + 1], preC[KM + 1];  // prefix sums: log diag(L_H), log diag(L_A), w^2, comp
  double logm, lgphi, c; double ldH, ldA, quad;
  std::vector<double> XS;                  // row-major n x KM copy of the member columns (direct mode)
};
static void build_support(const Data& D, Support& s, const std::vector<int>& S, double phi) {
  int k = (int)S.size(), n = D.n; s.k = k; double n1 = n + 1.0;
  for (int a = 0; a < k; ++a) s.mem[a] = S[a];
  double Gs[KM][KM];
  for (int a = 0; a < k; ++a) for (int b = 0; b <= a; ++b) {
    const double* xa = D.col(S[a]); const double* xb = D.col(S[b]); double g = 0; for (int i = 0; i < n; ++i) g += xa[i] * xb[i];
    Gs[a][b] = g; Gs[b][a] = g; }
  for (int a = 0; a < k; ++a) for (int b = 0; b < k; ++b) { s.MH[a][b] = n1 * Gs[a][b] + (a == b ? 1.0 : 0.0); s.MA[a][b] = Gs[a][b] + (a == b ? 1.0 : 0.0); }
  auto chol = [&](double M[KM][KM], double L[KM][KM]) {
    for (int a = 0; a < k; ++a) for (int b = 0; b < k; ++b) L[a][b] = M[a][b];
    for (int j = 0; j < k; ++j) { double d = L[j][j]; for (int t = 0; t < j; ++t) d -= L[j][t] * L[j][t]; double l = std::sqrt(d); L[j][j] = l;
      for (int i = j + 1; i < k; ++i) { double x = L[i][j]; for (int t = 0; t < j; ++t) x -= L[i][t] * L[j][t]; L[i][j] = x / l; } } };
  chol(s.MH, s.LH); chol(s.MA, s.LA);
  s.preH[0] = s.preA[0] = s.preQ[0] = s.preC[0] = 0;
  for (int a = 0; a < k; ++a) {
    s.zS[a] = D.z[S[a]];
    double w = s.zS[a]; for (int t = 0; t < a; ++t) w -= s.LH[a][t] * s.wH[t]; s.wH[a] = w / s.LH[a][a];
    s.preH[a + 1] = s.preH[a] + std::log(s.LH[a][a]); s.preA[a + 1] = s.preA[a] + std::log(s.LA[a][a]);
    s.preQ[a + 1] = s.preQ[a] + s.wH[a] * s.wH[a]; s.preC[a + 1] = s.preC[a] + logr1[S[a]];
  }
  s.ldH = s.preH[k]; s.ldA = s.preA[k]; s.quad = s.preQ[k]; s.c = s.preC[k];
  double Q = D.yty - D.n * s.quad; double ldH = 2 * s.ldH, ldA = 2 * s.ldA;
  s.logm = D.logCn - 0.5 * (ldH - ldA) - D.nu * std::log(2 * D.b0 + Q);
  double lg0 = D.logprior[k] + s.c, d = (s.logm - D.logm0) - s.c; s.lgphi = lg0 + phi * d;
  s.XS.assign((size_t)n * KM, 0.0);
  for (int a = 0; a < k; ++a) { const double* xa = D.col(S[a]); for (int i = 0; i < n; ++i) s.XS[(size_t)i * KM + a] = xa[i]; }
}

static inline vd vlog_scalar(vd x) { alignas(64) double t[8]; _mm512_store_pd(t, x); for (int l = 0; l < 8; ++l) t[l] = std::log(t[l]); return _mm512_load_pd(t); }
static inline vd vexp_scalar(vd x) { alignas(64) double t[8]; _mm512_store_pd(t, x); for (int l = 0; l < 8; ++l) t[l] = std::exp(t[l]); return _mm512_load_pd(t); }

// Bit form: log m(S u {j}) for 8 labels j that share the sorted insertion position q. u[a] = G(mem[a], j), gjj, zj.
// Entries of the two Cholesky factors that do not involve the label are the cached ones of S (leading-submatrix
// property of the row/column recurrences in v3_score.h:76-90); the others follow the same operation order.
// Returns false if a pivot is not positive or Q is in the q_nonneg regime (caller falls back to the scalar reference).
template <bool FASTLOG>
static inline bool flip8_bit(const Data& D, const Support& s, int q, const vd* u, vd gjj, vd zj, vd& logm_out) {
  const int k = s.k, kk = k + 1; const double n1 = D.n + 1.0;
  auto sidx = [q](int t) { return t < q ? t : t - 1; };
  vd ld[2]; vd w[KM + 1]; vd quad;
  for (int which = 0; which < 2; ++which) {
    const double (*Ls)[KM] = which == 0 ? s.LH : s.LA; const double (*Ms)[KM] = which == 0 ? s.MH : s.MA;
    vd L[KM + 1][KM + 1];
    auto Mlab = [&](int a) { return which == 0 ? _mm512_add_pd(_mm512_mul_pd(bc(n1), u[a]), bc(0.0)) : _mm512_add_pd(u[a], bc(0.0)); };
    // row q, columns c < q
    for (int c = 0; c < q; ++c) { vd x = Mlab(c); for (int t = 0; t < c; ++t) x = _mm512_sub_pd(x, _mm512_mul_pd(L[q][t], bc(Ls[c][t]))); L[q][c] = _mm512_div_pd(x, bc(Ls[c][c])); }
    // columns c >= q
    for (int c = q; c < kk; ++c) {
      vd d = (c == q) ? (which == 0 ? _mm512_add_pd(_mm512_mul_pd(bc(n1), gjj), bc(1.0)) : _mm512_add_pd(gjj, bc(1.0))) : bc(Ms[c - 1][c - 1]);
      for (int t = 0; t < c; ++t) {
        vd lct = (t < q && c != q) ? bc(Ls[c - 1][t]) : L[c][t];
        d = _mm512_sub_pd(d, _mm512_mul_pd(lct, lct)); }
      if (_mm512_cmp_pd_mask(d, bc(0.0), _CMP_GT_OQ) != 0xFF) return false;
      vd l = _mm512_sqrt_pd(d); L[c][c] = l;
      for (int i = c + 1; i < kk; ++i) {
        vd x = (c == q) ? Mlab(i - 1) : bc(Ms[i - 1][c - 1]);
        for (int t = 0; t < c; ++t) {
          vd lit = (t < q) ? bc(Ls[i - 1][t]) : L[i][t];
          vd lct = (t < q && c != q) ? bc(Ls[c - 1][t]) : L[c][t];
          x = _mm512_sub_pd(x, _mm512_mul_pd(lit, lct)); }
        L[i][c] = _mm512_div_pd(x, l); }
    }
    vd acc = bc(which == 0 ? s.preH[q] : s.preA[q]);
    for (int a = q; a < kk; ++a) acc = _mm512_add_pd(acc, FASTLOG ? _ZGVeN8v_log(L[a][a]) : vlog_scalar(L[a][a]));
    ld[which] = acc;
    if (which == 0) {
      quad = bc(s.preQ[q]);
      for (int i = q; i < kk; ++i) {
        vd x = (i == q) ? zj : bc(s.zS[i - 1]);
        for (int t = 0; t < i; ++t) {
          vd lit = (i == q) ? L[q][t] : ((t < q) ? bc(Ls[i - 1][t]) : L[i][t]);
          vd wt = (t < q) ? bc(s.wH[t]) : w[t];
          x = _mm512_sub_pd(x, _mm512_mul_pd(lit, wt)); }
        w[i] = _mm512_div_pd(x, L[i][i]);
        quad = _mm512_add_pd(quad, _mm512_mul_pd(w[i], w[i])); }
    }
  }
  vd Q = _mm512_sub_pd(bc(D.yty), _mm512_mul_pd(bc((double)D.n), quad));
  if (_mm512_cmp_pd_mask(Q, bc(1e-8 * D.yty), _CMP_LT_OQ)) return false;
  vd ldH = _mm512_mul_pd(ld[0], bc(2.0)), ldA = _mm512_mul_pd(ld[1], bc(2.0));
  vd arg = _mm512_add_pd(bc(2 * D.b0), Q);
  vd la = FASTLOG ? _ZGVeN8v_log(arg) : vlog_scalar(arg);
  logm_out = _mm512_sub_pd(_mm512_sub_pd(bc(D.logCn), _mm512_mul_pd(bc(0.5), _mm512_sub_pd(ldH, ldA))), _mm512_mul_pd(bc(D.nu), la));
  return true;
}
// Class A: bordered update (label appended last), FMA and libmvec allowed. Same exact-arithmetic value.
static inline void flip8_A(const Data& D, const Support& s, const vd* u, vd gjj, vd zj, vd& logm_out) {
  const int k = s.k; const double n1 = D.n + 1.0;
  vd vH[KM], vA[KM]; vd dH = _mm512_fmadd_pd(bc(n1), gjj, bc(1.0)), dA = _mm512_add_pd(gjj, bc(1.0)); vd wz = zj;
  for (int c = 0; c < k; ++c) {
    vd x = _mm512_mul_pd(bc(n1), u[c]), y = u[c];
    for (int t = 0; t < c; ++t) { x = _mm512_fnmadd_pd(vH[t], bc(s.LH[c][t]), x); y = _mm512_fnmadd_pd(vA[t], bc(s.LA[c][t]), y); }
    vH[c] = _mm512_mul_pd(x, bc(1.0 / s.LH[c][c])); vA[c] = _mm512_mul_pd(y, bc(1.0 / s.LA[c][c]));
    dH = _mm512_fnmadd_pd(vH[c], vH[c], dH); dA = _mm512_fnmadd_pd(vA[c], vA[c], dA); wz = _mm512_fnmadd_pd(vH[c], bc(s.wH[c]), wz);
  }
  vd quad = _mm512_add_pd(bc(s.quad), _mm512_div_pd(_mm512_mul_pd(wz, wz), dH));
  vd Q = _mm512_fnmadd_pd(bc((double)D.n), quad, bc(D.yty));
  vd t1 = _ZGVeN8v_log(_mm512_div_pd(dH, dA)), t2 = _ZGVeN8v_log(_mm512_add_pd(bc(2 * D.b0), Q));
  logm_out = _mm512_sub_pd(bc(D.logCn - (s.ldH - s.ldA)), _mm512_fmadd_pd(bc(D.nu), t2, _mm512_mul_pd(bc(0.5), t1)));
}
// Gibbs inclusion odds o_j = plogis(lgphi(S u j) - lgphi(S)), comp summed in sorted order (singleton blocks stand-in).
template <bool FASTEXP>
static inline vd odds8(const Data& D, const Support& s, int q, vd logm, vd lr1, double phi) {
  vd c = _mm512_add_pd(bc(s.preC[q]), lr1);
  for (int a = q; a < s.k; ++a) c = _mm512_add_pd(c, bc(logr1[s.mem[a]]));
  vd lg0 = _mm512_add_pd(bc(D.logprior[s.k + 1]), c);
  vd d = _mm512_sub_pd(_mm512_sub_pd(logm, bc(D.logm0)), c);
  vd la = _mm512_sub_pd(_mm512_add_pd(lg0, _mm512_mul_pd(bc(phi), d)), bc(s.lgphi));
  __mmask8 pos = _mm512_cmp_pd_mask(la, bc(0.0), _CMP_GE_OQ);
  vd e = FASTEXP ? _ZGVeN8v_exp(_mm512_mask_sub_pd(la, pos, bc(0.0), la)) : vexp_scalar(_mm512_mask_sub_pd(la, pos, bc(0.0), la));
  vd o_neg = _mm512_div_pd(e, _mm512_add_pd(bc(1.0), e)), o_pos = _mm512_div_pd(bc(1.0), _mm512_add_pd(bc(1.0), e));
  return _mm512_mask_blend_pd(pos, o_neg, o_pos);
}
// Addressed uniform stand-in: SplitMix64 finaliser of (key, position); 53 bits. (A production build would use a
// reviewed counter-based generator; the cost is of the same order.)
static inline vd unif8(uint64_t key, __m512i pos) {
  __m512i z = _mm512_add_epi64(_mm512_set1_epi64((long long)key), _mm512_mullo_epi64(pos, _mm512_set1_epi64((long long)0x9E3779B97F4A7C15ULL)));
  z = _mm512_mullo_epi64(_mm512_xor_si512(z, _mm512_srli_epi64(z, 30)), _mm512_set1_epi64((long long)0xBF58476D1CE4E5B9ULL));
  z = _mm512_mullo_epi64(_mm512_xor_si512(z, _mm512_srli_epi64(z, 27)), _mm512_set1_epi64((long long)0x94D049BB133111EBULL));
  z = _mm512_xor_si512(z, _mm512_srli_epi64(z, 31));
  return _mm512_mul_pd(_mm512_cvtepu64_pd(_mm512_srli_epi64(z, 11)), bc(0x1.0p-53));
}

static void draw_order(Rng& r, std::vector<uint32_t>& ord, int m) {
  ord.resize(m); for (int i = 0; i < m; ++i) ord[i] = i;
  for (int i = m - 1; i >= 1; --i) { int jj = (int)std::floor(r.u() * (i + 1)); std::swap(ord[i], ord[jj]); }
}

int main(int argc, char** argv) {
  if (argc < 2) return 1;
  std::string mode = argv[1];
  const int n = 200; const double phi = 1.0;
  if (mode == "bw") {
    double gb = atof(argv[2]); int T = atoi(argv[3]); size_t len = (size_t)(gb * 1e9 / 8);
    std::vector<double> a(len);
    #pragma omp parallel for num_threads(T)
    for (size_t i = 0; i < len; ++i) a[i] = 1.0;
    double best = 1e99, sum = 0;
    for (int rep = 0; rep < 5; ++rep) { double t0 = now(); double s = 0;
      #pragma omp parallel for reduction(+:s) num_threads(T) schedule(static)
      for (size_t i = 0; i < len; ++i) s += a[i];
      best = std::min(best, now() - t0); sum += s; }
    printf("bw threads=%d GB=%.1f best_s=%.4f read_GBps=%.1f (check %.0f)\n", T, gb, best, gb / best, sum); return 0;
  }
  if (mode == "perm") {
    int p = atoi(argv[2]), reps = atoi(argv[3]); Rng r; r.g.seed_stream(5, 5); std::vector<uint32_t> ord, inv(p + 16);
    double t0 = now(); for (int k = 0; k < reps; ++k) draw_order(r, ord, p + 16); double t1 = now();
    for (int k = 0; k < reps; ++k) for (int i = 0; i < p + 16; ++i) inv[ord[i]] = i; double t2 = now();
    printf("perm p=%d: fisher_yates %.2f ms (%.2f ns/label), inverse %.2f ms (%.2f ns/label) [%u]\n", p, 1e3 * (t1 - t0) / reps,
           1e9 * (t1 - t0) / reps / p, 1e3 * (t2 - t1) / reps, 1e9 * (t2 - t1) / reps / p, inv[7]); return 0;
  }
  int p = atoi(argv[2]), T = atoi(argv[3]);
  Data D; double t0 = now(); make_data(D, n, p, T);
  printf("data n=%d p=%d gen+z+logr1 %.1f s; logm0=%.4f\n", n, p, now() - t0, D.logm0);

  if (mode == "direct") {
    long steps = atol(argv[4]); int kx = atoi(argv[5]);
    double tot_s = 0; long tot_steps = 0; double chk = 0; long mism = 0, checked = 0; double t_order = 0;
    #pragma omp parallel num_threads(T) reduction(+:tot_s,tot_steps,chk,mism,checked,t_order)
    {
      int th = omp_get_thread_num(); Rng r; r.g.seed_stream(99, th);
      std::vector<int> S = truth; while ((int)S.size() < 5 + kx) { int j = (int)(r.u() * p); if (!std::binary_search(S.begin(), S.end(), j)) v3::sorted_insert(S, j); }
      Support s; build_support(D, s, S, phi); Scorer sc(&D);
      std::vector<uint32_t> ord; double ta = now(); draw_order(r, ord, p); t_order += now() - ta;
      const int k = s.k; double acc_chk = 0; long acc = 0;
      std::vector<int> chkj; std::vector<double> chkv;
      double tb = now();
      for (long st = 0; st < steps; ++st) {
        int j = ord[st % p];
        const double* xj = D.col(j);
        alignas(64) double u[KM] = {0, 0, 0, 0, 0, 0, 0, 0};
        const double* xs = s.XS.data();
        for (int i = 0; i < n; ++i) { double x = xj[i]; for (int a = 0; a < KM; ++a) u[a] += xs[(size_t)i * KM + a] * x; }  // sequential in i per lane
        int q = (int)(std::lower_bound(S.begin(), S.end(), j) - S.begin());
        if (q < k && S[q] == j) continue;   // member: removal handled elsewhere
        // full Cholesky of both (k+1)x(k+1) matrices in sorted order, as try_chol
        double MH[KM + 1][KM + 1], MA[KM + 1][KM + 1]; const int kk = k + 1; const double n1 = n + 1.0;
        auto sidx = [q](int t) { return t < q ? t : t - 1; };
        double gjj = diagG[j];
        for (int a = 0; a < kk; ++a) for (int b = 0; b <= a; ++b) {
          double g; bool la = a == q, lb = b == q;
          if (la && lb) { MH[a][b] = n1 * gjj + 1.0; MA[a][b] = gjj + 1.0; continue; }
          if (la) g = u[sidx(b)]; else if (lb) g = u[sidx(a)]; else { MH[a][b] = s.MH[sidx(a)][sidx(b)]; MA[a][b] = s.MA[sidx(a)][sidx(b)]; continue; }
          MH[a][b] = n1 * g + 0.0; MA[a][b] = g + 0.0; }
        double ld2[2]; double w[KM + 1], quad = 0;
        for (int which = 0; which < 2; ++which) {
          double (*L)[KM + 1] = which == 0 ? MH : MA;
          for (int c = 0; c < kk; ++c) { double d = L[c][c]; for (int t = 0; t < c; ++t) d -= L[c][t] * L[c][t]; double l = std::sqrt(d); L[c][c] = l;
            for (int i = c + 1; i < kk; ++i) { double x = L[i][c]; for (int t = 0; t < c; ++t) x -= L[i][t] * L[c][t]; L[i][c] = x / l; } }
          double a2 = 0; for (int a = 0; a < kk; ++a) a2 += std::log(L[a][a]); ld2[which] = a2;
          if (which == 0) for (int i = 0; i < kk; ++i) { double x = (i == q) ? D.z[j] : s.zS[sidx(i)]; for (int t = 0; t < i; ++t) x -= L[i][t] * w[t]; w[i] = x / L[i][i]; quad += w[i] * w[i]; }
        }
        double Q = D.yty - n * quad; double ldH = 2 * ld2[0], ldA = 2 * ld2[1];
        double lm = D.logCn - 0.5 * (ldH - ldA) - D.nu * std::log(2 * D.b0 + Q);
        double c = s.preC[q] + logr1[j]; for (int a = q; a < k; ++a) c += logr1[S[a]];
        double lg0 = D.logprior[k + 1] + c, d = (lm - D.logm0) - c; double o = v3::plogis_log(lg0 + phi * d - s.lgphi);
        acc += (r.u() < o); acc_chk += lm;
        if (st < 2000) { chkj.push_back(j); chkv.push_back(lm); }
      }
      tot_s += now() - tb;
      for (size_t c = 0; c < chkj.size(); ++c) { std::vector<int> Tm = S; v3::sorted_insert(Tm, chkj[c]); double ref = ref_logm(sc, Tm); ++checked; if (std::memcmp(&ref, &chkv[c], 8) != 0) ++mism; } tot_steps += steps; chk += acc_chk + acc;
    }
    printf("direct p=%d threads=%d k=%d steps/thread=%ld: %.1f ns/step per thread (checks untimed); order draw %.1f ms/round; "
           "bit mismatches vs v3 scorer %ld of %ld [chk %.6f]\n", p, T, 5 + kx, steps, 1e9 * tot_s / tot_steps, 1e3 * t_order / T, mism, checked, chk);
    return 0;
  }
  if (mode == "batch") {
    int G = atoi(argv[4]), kx = atoi(argv[5]), div = atoi(argv[6]), variant = atoi(argv[7]), Bk = atoi(argv[8]);
    double frac = argc > 9 ? atof(argv[9]) : 1.0;
    Rng r; r.g.seed_stream(4242, 1);
    std::vector<Support> sup(G); std::vector<std::vector<int>> Sg(G); std::vector<int> A;
    for (int g = 0; g < G; ++g) {
      std::vector<int> S = div ? std::vector<int>() : truth; int target = (div ? 5 : 5) + kx;
      while ((int)S.size() < target) { int j = (int)(r.u() * p); if (!std::binary_search(S.begin(), S.end(), j)) v3::sorted_insert(S, j); }
      Sg[g] = S; build_support(D, sup[g], S, phi); for (int j : S) A.push_back(j);
    }
    std::sort(A.begin(), A.end()); A.erase(std::unique(A.begin(), A.end()), A.end()); int nA = (int)A.size();
    for (int g = 0; g < G; ++g) for (int a = 0; a < sup[g].k; ++a) sup[g].arow[a] = (int)(std::lower_bound(A.begin(), A.end(), sup[g].mem[a]) - A.begin());
    // contiguous copy of the active columns (4.8 MB at |A| = 3000)
    std::vector<double> XA((size_t)nA * n); for (int a = 0; a < nA; ++a) std::memcpy(&XA[(size_t)a * n], D.col(A[a]), 8 * n);
    // inverse round orders, one per support (particle)
    double tp = now(); std::vector<std::vector<uint32_t>> inv(G);
    #pragma omp parallel for num_threads(T) schedule(dynamic, 1)
    for (int g = 0; g < G; ++g) { Rng rr; rr.g.seed_stream(31337, g); std::vector<uint32_t> ord; draw_order(rr, ord, p + 16); inv[g].resize(p + 16); for (int i = 0; i < p + 16; ++i) inv[g][ord[i]] = i; }
    tp = now() - tp;
    int ntile = (p + Bk - 1) / Bk; int tstep = std::max(1, (int)std::lround(1.0 / frac));
    double t_tr = 0, t_gemm = 0, t_post = 0; long nscore = 0, nacc = 0, nfallback = 0, mism = 0, checked = 0; double rbsum = 0; long labels_done = 0;
    double wall0 = now();
    #pragma omp parallel num_threads(T) reduction(+:t_tr,t_gemm,t_post,nscore,nacc,nfallback,mism,checked,rbsum,labels_done)
    {
      Scorer sc(&D);
      double* Tt = (double*)aligned_alloc(64, (size_t)n * Bk * 8); double* P = (double*)aligned_alloc(64, (size_t)nA * Bk * 8);
      double* rb = (double*)aligned_alloc(64, (size_t)Bk * 8);
      #pragma omp for schedule(dynamic, 4)
      for (int ti = 0; ti < ntile; ti += tstep) {
        int j0 = ti * Bk, nb = std::min(Bk, p - j0); if (nb < Bk) continue;   // ragged last tile skipped in the benchmark
        double ta = now();
        for (int jj = 0; jj < nb; ++jj) { const double* x = D.col(j0 + jj); for (int i = 0; i < n; ++i) Tt[(size_t)i * Bk + jj] = x[i]; }
        double tb = now();
        // P[a][jj] = sum_i xa[i] * x_j[i], sequential in i for every lane (no FMA: -ffp-contract=off) => bits of the scalar sum
        for (int a = 0; a < nA; ++a) {
          const double* xa = &XA[(size_t)a * n]; double* Pa = P + (size_t)a * Bk;
          for (int c0 = 0; c0 < nb; c0 += 64) {
            vd s0 = bc(0), s1 = bc(0), s2 = bc(0), s3 = bc(0), s4 = bc(0), s5 = bc(0), s6 = bc(0), s7 = bc(0);
            const double* tp0 = Tt + c0;
            for (int i = 0; i < n; ++i) { vd xi = bc(xa[i]); const double* row = tp0 + (size_t)i * Bk;
              s0 = _mm512_add_pd(s0, _mm512_mul_pd(xi, _mm512_load_pd(row)));      s1 = _mm512_add_pd(s1, _mm512_mul_pd(xi, _mm512_load_pd(row + 8)));
              s2 = _mm512_add_pd(s2, _mm512_mul_pd(xi, _mm512_load_pd(row + 16))); s3 = _mm512_add_pd(s3, _mm512_mul_pd(xi, _mm512_load_pd(row + 24)));
              s4 = _mm512_add_pd(s4, _mm512_mul_pd(xi, _mm512_load_pd(row + 32))); s5 = _mm512_add_pd(s5, _mm512_mul_pd(xi, _mm512_load_pd(row + 40)));
              s6 = _mm512_add_pd(s6, _mm512_mul_pd(xi, _mm512_load_pd(row + 48))); s7 = _mm512_add_pd(s7, _mm512_mul_pd(xi, _mm512_load_pd(row + 56))); }
            _mm512_store_pd(Pa + c0, s0); _mm512_store_pd(Pa + c0 + 8, s1); _mm512_store_pd(Pa + c0 + 16, s2); _mm512_store_pd(Pa + c0 + 24, s3);
            _mm512_store_pd(Pa + c0 + 32, s4); _mm512_store_pd(Pa + c0 + 40, s5); _mm512_store_pd(Pa + c0 + 48, s6); _mm512_store_pd(Pa + c0 + 56, s7);
          }
        }
        double tc = now();
        for (int jj = 0; jj < nb; ++jj) rb[jj] = 0;
        bool check_tile = (getenv("CHECK") != nullptr) && (ti == 0 || ti == tstep * 7);
        for (int g = 0; g < G; ++g) {
          const Support& s = sup[g]; const int k = s.k; const uint32_t* ig = inv[g].data() + j0;
          for (int v = 0; v < nb; v += 8) {
            int ja = j0 + v, jb = ja + 7;
            int qa = (int)(std::lower_bound(s.mem, s.mem + k, ja) - s.mem), qb = (int)(std::upper_bound(s.mem, s.mem + k, jb) - s.mem);
            vd logm; bool ok = (qa == qb);
            vd u[KM]; if (ok) { for (int a = 0; a < k; ++a) u[a] = _mm512_load_pd(P + (size_t)s.arow[a] * Bk + v);
              vd gjj = _mm512_loadu_pd(&diagG[ja]); vd zj = _mm512_loadu_pd(&D.z[ja]);
              if (variant == 0) ok = flip8_bit<false>(D, s, qa, u, gjj, zj, logm);
              else if (variant == 1) ok = flip8_bit<true>(D, s, qa, u, gjj, zj, logm);
              else flip8_A(D, s, u, gjj, zj, logm); }
            if (!ok) {   // a member inside the vector, or a numerical fallback: scalar reference per label
              ++nfallback; alignas(64) double lm[8];
              for (int l = 0; l < 8; ++l) { int j = ja + l; std::vector<int> Tm = Sg[g]; if (std::binary_search(Tm.begin(), Tm.end(), j)) { lm[l] = s.logm; continue; } v3::sorted_insert(Tm, j); lm[l] = ref_logm(sc, Tm); }
              logm = _mm512_load_pd(lm); qa = 0;   // (odds of these 8 labels are not exact in the benchmark; counted, negligible share)
            }
            vd o = (variant == 0) ? odds8<false>(D, s, qa, logm, _mm512_loadu_pd(&logr1[ja]), phi) : odds8<true>(D, s, qa, logm, _mm512_loadu_pd(&logr1[ja]), phi);
            __m512i pos = _mm512_cvtepu32_epi64(_mm256_loadu_si256((const __m256i*)(ig + v)));
            vd uu = unif8(0xABCDEF12345ULL * (g + 1), pos);
            nacc += __builtin_popcount(_mm512_cmp_pd_mask(uu, o, _CMP_LT_OQ));
            _mm512_store_pd(rb + v, _mm512_add_pd(_mm512_load_pd(rb + v), o));
            if (check_tile && ok && variant <= 1 && g < 16) { alignas(64) double lm[8]; _mm512_store_pd(lm, logm);
              for (int l = 0; l < 8; ++l) { std::vector<int> Tm = Sg[g]; v3::sorted_insert(Tm, ja + l); double ref = ref_logm(sc, Tm); ++checked;
                if (variant == 0 ? std::memcmp(&ref, &lm[l], 8) != 0 : std::fabs(ref - lm[l]) > 1e-9 * std::fabs(ref)) ++mism; } }
            if (check_tile && ok && variant == 2 && g < 16) { alignas(64) double lm[8]; _mm512_store_pd(lm, logm);
              for (int l = 0; l < 8; ++l) { std::vector<int> Tm = Sg[g]; v3::sorted_insert(Tm, ja + l); double ref = ref_logm(sc, Tm); ++checked; if (std::fabs(ref - lm[l]) > 1e-9 * std::fabs(ref)) ++mism; } }
          }
          nscore += nb;
        }
        for (int jj = 0; jj < nb; ++jj) rbsum += rb[jj];
        double td = now(); t_tr += tb - ta; t_gemm += tc - tb; t_post += td - tc; labels_done += nb;
      }
      free(Tt); free(P); free(rb);
    }
    double wall = now() - wall0;
    printf("batch p=%d threads=%d G=%d k=%d div=%d variant=%d Bk=%d |A|=%d labels=%ld\n", p, T, G, 5 + kx, div, variant, Bk, nA, labels_done);
    printf("  thread-seconds: transpose %.2f, products %.2f (%.3f ns per madd; %.1f ns per label per active column), post %.2f (%.1f ns per score)\n",
           t_tr, t_gemm, 1e9 * t_gemm / ((double)labels_done * nA * n), 1e9 * t_gemm / ((double)labels_done * nA), t_post, 1e9 * t_post / nscore);
    printf("  total %.1f ns per (support,label) thread-time; wall %.2f s; round orders %.2f s wall for G (%.1f ms each per thread);\n",
           1e9 * (t_tr + t_gemm + t_post) / nscore, wall, tp, 1e3 * tp * std::min(T, G) / G);
    printf("  accepts %ld, scalar fallbacks %ld vectors of %ld, check mismatches %ld of %ld (variant 0: exact bits vs v3 scorer; 1,2: rel 1e-9) [rb %.6f]\n",
           nacc, nfallback, nscore / 8, mism, checked, rbsum);
    return 0;
  }
  return 1;
}
