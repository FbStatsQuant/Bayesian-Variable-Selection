// start_mass_v4.cpp -- START-MASS driver (lead START-MASS, 2026-12-01). Lives OUTSIDE the frozen engine; links the frozen
// engine_v4 library (p1m-freeze-F2 = e993ece2) and calls its own start-law code. Never edits the engine.
// Reads: data.bin (prep::load_data: logprior, orig map) and setup.bin (setup::read_setup_bin: partition, tables, logZbar0,
// stored start mode). Prints one JSON object.
//   route A  (engine Start::log_gamma0):   log pi0(S) = logprior[|S|] + Start::comp(S) - logZbar0
//   route B1 (sampler chain, log space):   log size_logmass[k] + sum_b log P(k_b | r) + sum_b log P(code_b | k_b),
//            P(k_b=j|r) = e_b(j) F_b(r-j) / F_{b+1}(r), P(code|j) = r_b(code)/e_b(j): the factors draw_pi0 samples from.
//   route B2 (sampler's own cumulative rows): the same chain with each probability read as a difference of the
//            cumulative rows draw_pi0 uses (size_cum, setup::cond_row, setup::sub_cum_of); may underflow for tiny factors.
// usage: start_mass_v4 <data.bin> <setup.bin> <S0 original 1-based, comma-separated>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <vector>
#include "v4/data.h"
#include "v4/prep.h"
#include "v4/setup.h"

using namespace v4;
using namespace v4::setup;

static double cumdiff(const double* c, int i) { return c[i] - (i > 0 ? c[i - 1] : 0.0); }

int main(int argc, char** argv) {
  if (argc != 4) { fprintf(stderr, "usage: %s data.bin setup.bin S0csv\n", argv[0]); return 2; }
  std::string dh, sh;
  Data D = prep::load_data(argv[1], &dh);
  SetupResult R = read_setup_bin(argv[2], &sh);
  const Partition& P = R.part; const Tables& T = R.tab;
  const int K = T.K, J = T.J;
  std::map<int32_t, int32_t> o2i;
  for (int32_t i = 0; i < D.p; ++i) o2i[D.orig[i]] = i;
  std::vector<int32_t> S0o; { std::stringstream ss(argv[3]); std::string t; while (std::getline(ss, t, ',')) S0o.push_back(std::atoi(t.c_str())); }
  Model S0; int missing = 0;
  for (int32_t o : S0o) { auto it = o2i.find(o); if (it == o2i.end()) ++missing; else S0.push_back(it->second); }
  std::sort(S0.begin(), S0.end());
  Start st; st.D = &D; st.P = &P; st.T = &T; st.logZbar0 = T.logZbar0; st.mode = R.mode;

  auto routeA = [&](const Model& S) { return st.log_gamma0(S) - st.logZbar0; };
  // per-block sizes and codes of S
  auto blocks_of = [&](const Model& S) {
    std::map<int, uint32_t> m; for (int32_t i : S) m[P.blk[i]] |= (1u << P.pos[i]); return m; };
  auto routeB = [&](const Model& S, double& b2, int& b2_underflow) {
    auto bm = blocks_of(S);
    const int k = (int)S.size();
    double b1 = T.size_logmass[k];
    b2 = std::log(cumdiff(T.size_cum.data(), k)); b2_underflow = 0;
    int r = k;
    CondScratch cs;
    for (int b = J - 1; b >= 0 && r > 0; --b) {
      auto it = bm.find(b); const int j = it == bm.end() ? 0 : __builtin_popcount(it->second);
      const double* pr = &T.logprof[T.logprof_ptr[b]];
      b1 += pr[j] + T.logF_at(b, r - j) - T.logF_at(b + 1, r);
      const int len = cond_row(T, b, r, cs);
      double pd = (j < len) ? cumdiff(cs.row, j) : 0.0;
      if (pd > 0) b2 += std::log(pd); else { ++b2_underflow; b2 = NEG_INF; }
      r -= j;
    }
    std::vector<double> sc;
    for (auto& [b, code] : bm) {
      const int j = __builtin_popcount(code);
      b1 += T.logr[T.code_ptr[b] + code] - T.logprof[T.logprof_ptr[b] + j];
      sub_cum_of(T, b, P.size(b), j, sc);
      uint32_t n; const uint32_t* cs2 = codes_of_size(P.size(b), j, &n);
      int idx = -1; for (uint32_t q = 0; q < n; ++q) if (cs2[q] == code) idx = (int)q;
      double pd = cumdiff(sc.data(), idx);
      if (pd > 0) b2 += std::log(pd); else { ++b2_underflow; b2 = NEG_INF; }
    }
    return b1;
  };
  auto jarr = [](const std::vector<int32_t>& v) { std::string s = "["; for (size_t i = 0; i < v.size(); ++i) s += (i ? "," : "") + std::to_string(v[i]); return s + "]"; };
  auto jd = [](double x) { char b[64]; if (std::isinf(x)) return std::string(x < 0 ? "\"-inf\"" : "\"inf\""); snprintf(b, 64, "%.17g", x); return std::string(b); };

  // S0
  double b2; int uf; const double A = routeA(S0); const double B1 = routeB(S0, b2, uf);
  auto bm = blocks_of(S0);
  std::string blk = "[";
  bool first = true;
  for (auto& [b, code] : bm) {
    std::vector<int32_t> mem_o; for (int t = 0; t < P.size(b); ++t) mem_o.push_back(D.orig[P.block(b)[t]]);
    std::vector<int32_t> tin; for (int t = 0; t < P.size(b); ++t) if (code & (1u << t)) tin.push_back(D.orig[P.block(b)[t]]);
    char hdr[256]; snprintf(hdr, 256, "{\"block\":%d,\"size\":%d,\"k_b\":%d,\"log_r\":%s,", b, P.size(b), __builtin_popcount(code), jd(T.logr[T.code_ptr[b] + code]).c_str());
    blk += std::string(first ? "" : ",") + hdr + "\"truth_orig\":" + jarr(tin) + ",\"members_orig\":" + jarr(mem_o) + "}";
    first = false;
  }
  blk += "]";
  // stored start mode (setup's start_mode) and its recomputed log gamma0
  const Model& M = R.mode.S;
  const double Am = routeA(M); double mb2; int muf; const double Bm = routeB(M, mb2, muf);
  std::vector<int32_t> Mo; for (int32_t i : M) Mo.push_back(D.orig[i]);
  std::sort(Mo.begin(), Mo.end());
  std::set<int32_t> s0set(S0o.begin(), S0o.end()), mset(Mo.begin(), Mo.end());
  std::vector<int32_t> miss, add;
  for (int32_t o : S0o) if (!mset.count(o)) miss.push_back(o);
  for (int32_t o : Mo) if (!s0set.count(o)) add.push_back(o);
  // size law at |S0|
  printf("{\"data_bin_hash\":\"%s\",\"setup_bin_hash\":\"%s\",\"n\":%d,\"p\":%d,\"K\":%d,\"J\":%d,\"B\":%d,\"logZbar0\":%s,", dh.c_str(), sh.c_str(), D.n, D.p, K, J, R.B, jd(T.logZbar0).c_str());
  printf("\"S0_orig\":%s,\"S0_internal\":%s,\"S0_missing_after_prep\":%d,", jarr(S0o).c_str(), jarr(S0).c_str(), missing);
  printf("\"log_pi0_S0\":{\"routeA_log_gamma0_minus_logZbar0\":%s,\"routeB1_sampler_chain_log\":%s,\"routeB2_sampler_cum_rows\":%s,\"B2_underflows\":%d,\"A_minus_B1\":%s},",
         jd(A).c_str(), jd(B1).c_str(), jd(b2).c_str(), uf, jd(A - B1).c_str());
  printf("\"log_prior_k0\":%s,\"comp_S0\":%s,\"size_logmass_k0\":%s,", jd(D.logprior[S0.size()]).c_str(), jd(st.comp(S0)).c_str(), jd(T.size_logmass[S0.size()]).c_str());
  printf("\"S0_blocks_count\":%zu,\"S0_blocks\":%s,", bm.size(), blk.c_str());
  printf("\"mode\":{\"S_orig\":%s,\"size\":%zu,\"stored_lg0\":%s,\"log_pi0_stored_lg0_minus_logZbar0\":%s,\"log_pi0_routeA\":%s,\"log_pi0_routeB1\":%s,\"log_pi0_routeB2\":%s,\"ties\":%ld,\"truncated\":%d,\"tie_dp_used\":%d,\"misses_truth\":%s,\"adds_false\":%s,\"blocks_count\":%zu},",
         jarr(Mo).c_str(), M.size(), jd(R.mode.lg0).c_str(), jd(R.mode.lg0 - T.logZbar0).c_str(), jd(Am).c_str(), jd(Bm).c_str(), jd(mb2).c_str(), R.mode.ties, (int)R.mode.truncated, (int)R.mode.tie_dp_used,
         jarr(miss).c_str(), jarr(add).c_str(), blocks_of(M).size());
  printf("\"log_pi0_S0_minus_mode\":%s}\n", jd(A - Am).c_str());
  return 0;
}
