// start_mass_v3.cpp -- START-MASS driver for the frozen v3.1.1 R core (ext/smcbvs_core@7100bb3b, tag
// method-v3.1.1-listpip). Lives OUTSIDE the frozen core: it #includes the frozen v3_core.cpp VERBATIM (all algorithm code
// is the engine's own) and adds thin exported wrappers. The R driver assigns this module to .v3cpp, so the frozen R
// functions (v3_budgets, v3_context, v3_setup, v3_start_logmass, v3_discrepancy, v3_start_draw) run on it unchanged.
// Compiled with the frozen Makevars.v3 flags (R_MAKEVARS_USER) like v3_compile.
#include "/home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass/src_7100bb3b/Scripts/SMC_BVS/core/cpp/v3_core.cpp"
#include <map>
#include <algorithm>

// ---- the frozen entry points, re-exported under their own names (the included file's export tags are not scanned)
// [[Rcpp::export(name = "cpp_exact_count")]]
List sm_exact_count(double n_, double p_, double N0, double H0) { return cpp_exact_count(n_, p_, N0, H0); }
// [[Rcpp::export(name = "cpp_context")]]
List sm_context(NumericMatrix X, NumericVector y, IntegerVector orig, bool return_gram) { return cpp_context(X, y, orig, return_gram); }
// [[Rcpp::export(name = "cpp_score")]]
List sm_score(SEXP ctx, SEXP S) { return cpp_score(ctx, S); }
// [[Rcpp::export(name = "cpp_setup")]]
List sm_setup(SEXP ctx, int B) { return cpp_setup(ctx, B); }
// [[Rcpp::export(name = "cpp_start_logmass")]]
double sm_start_logmass(SEXP start, SEXP S) { return cpp_start_logmass(start, S); }
// [[Rcpp::export(name = "cpp_start_draw")]]
List sm_start_draw(SEXP start, int N, double seed, double stream, bool as_key) { return cpp_start_draw(start, N, seed, stream, as_key); }
// [[Rcpp::export(name = "cpp_discrepancy")]]
List sm_discrepancy(SEXP start, SEXP S) { return cpp_discrepancy(start, S); }

// ---- start mode: the engine's start_mode with the LS0 call's arguments (v3_core.cpp: start_mode(st, 1000000, tie_dp))
// [[Rcpp::export]]
List sm_start_mode(SEXP start, bool tie_dp = true) {
  HPtr h = get_holder(start); if (!h->has_start) stop("object has no start");
  const Start& st = *h->st;
  ModeResult m = start_mode(st, 1000000, tie_dp);
  return List::create(_["S"] = to_orig(*h->D, m.S), _["lg0"] = m.lg0, _["log_pi0_lg0"] = m.lg0 - st.logZbar0,
                      _["log_pi0_direct"] = st.log_pi0(m.S), _["ties"] = (double)m.ties, _["truncated"] = m.truncated,
                      _["tie_dp_used"] = m.tie_dp_used);
}

// ---- route B: the probability with which draw_pi0 (v3_start.h:158-176) produces S, from the sampler's own tables.
//  B1: log-space chain factors  size_logmass[k] + sum_b [logprof_b(j) + logF_b(r-j) - logF_{b+1}(r)] + sum_b [logr_b(c) - logprof_b(j)]
//  B2: the same chain read as differences of the stored cumulative rows the sampler draws from (size_cum, cond_cum, sub_cum)
// Also returns the blocks S meets (1-based block ids in packing order, block sizes, k_b, log r_b).
// [[Rcpp::export]]
List sm_chain(SEXP start, SEXP Sx) {
  HPtr h = get_holder(start); if (!h->has_start) stop("object has no start");
  const Start& st = *h->st; const Data& D = *h->D;
  std::vector<int> S = to_internal(D, Sx);
  const int k = (int)S.size(), J = st.J;
  std::map<int, uint32_t> bm; for (int i : S) bm[st.blk[i]] |= (1u << st.pos[i]);
  auto cd = [](const std::vector<double>& c, int i) { return c[i] - (i > 0 ? c[i - 1] : 0.0); };
  double b1 = st.size_logmass[k], b2 = std::log(cd(st.size_cum, k)); int under = 0;
  int r = k;
  for (int b = J - 1; b >= 0 && r > 0; --b) {
    auto it = bm.find(b); int j = it == bm.end() ? 0 : __builtin_popcount(it->second);
    b1 += st.logprof[b][j] + st.logF[b][r - j] - st.logF[b + 1][r];
    double pd = cd(st.cond_cum[b][r], j);
    if (pd > 0) b2 += std::log(pd); else { ++under; b2 = R_NegInf; }
    r -= j;
  }
  IntegerVector bid, bsz, kb; NumericVector lr; List mem;
  for (auto& [b, code] : bm) {
    int j = __builtin_popcount(code);
    b1 += st.logr[b][code] - st.logprof[b][j];
    const auto& codes = st.codes_by_size[b][j];
    int idx = (int)(std::find(codes.begin(), codes.end(), code) - codes.begin());
    double pd = cd(st.sub_cum[b][j], idx);
    if (pd > 0) b2 += std::log(pd); else { ++under; b2 = R_NegInf; }
    bid.push_back(b + 1); bsz.push_back((int)st.blocks[b].size()); kb.push_back(j); lr.push_back(st.logr[b][code]);
    mem.push_back(to_orig(D, st.blocks[b]));
  }
  return List::create(_["log_pi0_routeB1"] = b1, _["log_pi0_routeB2"] = b2, _["B2_underflows"] = under,
                      _["log_pi0_routeA"] = st.log_pi0(S), _["log_prior_k"] = D.logprior[k], _["comp"] = st.comp(S),
                      _["log_Zbar0"] = st.logZbar0, _["size_logmass_k"] = st.size_logmass[k], _["K"] = D.K, _["J"] = J,
                      _["blocks"] = bid, _["block_size"] = bsz, _["k_b"] = kb, _["log_r"] = lr, _["members"] = mem);
}
