// thm5_e1_v3.cpp -- THM5-DIAG E1 static scan for S1/S2 on the frozen v3.1.1 core (ext/smcbvs_core@7100bb3b, tag
// method-v3.1.1-listpip; the START_MASS verified export). Lives OUTSIDE the frozen core: it #includes the frozen
// v3_core.cpp VERBATIM (all scoring/start/LS0 code is the engine's own) and adds the THM5 scan (thm5_scan_core.h).
// Engine code called: v3::Scorer::score (log m), Start::comp / log_gamma0, Data::Gat (Gram), the neighbour graph Nb,
// start_mode(st, 1e6, tie_dp) and Engine::local_search (LS0 rule, v3_engine.h:370-420; deterministic, no RNG).
#include "/home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass/src_7100bb3b/Scripts/SMC_BVS/core/cpp/v3_core.cpp"
#include <omp.h>
#include "thm5_scan_core.h"

// ---- the frozen entry points, re-exported under their own names (as START_MASS drv_v3/start_mass_v3.cpp)
// [[Rcpp::export(name = "cpp_exact_count")]]
List t5_exact_count(double n_, double p_, double N0, double H0) { return cpp_exact_count(n_, p_, N0, H0); }
// [[Rcpp::export(name = "cpp_context")]]
List t5_context(NumericMatrix X, NumericVector y, IntegerVector orig, bool return_gram) { return cpp_context(X, y, orig, return_gram); }
// [[Rcpp::export(name = "cpp_score")]]
List t5_score(SEXP ctx, SEXP S) { return cpp_score(ctx, S); }
// [[Rcpp::export(name = "cpp_setup")]]
List t5_setup(SEXP ctx, int B) { return cpp_setup(ctx, B); }
// [[Rcpp::export]]
int thm5_mode_size(SEXP setup_ptr) { HPtr h = get_holder(setup_ptr); return (int)start_mode(*h->st, 1000000, true).S.size(); }

struct V3Adapter {
  const v3::Data& D; const v3::Start& st; const std::vector<std::vector<int>>& Nb;
  int n, p, K; double yty, b0, nu, logCn;
  std::vector<v3::Scorer> sc;
  V3Adapter(const v3::Data& d, const v3::Start& s, const std::vector<std::vector<int>>& nb) : D(d), st(s), Nb(nb) {
    n = D.n; p = D.p; K = D.K; yty = D.yty; b0 = D.b0; nu = D.nu; logCn = D.logCn;
    for (int t = 0; t < omp_get_max_threads(); ++t) sc.emplace_back(&D);
  }
  double z(int j) const { return D.z[j]; }
  double Gjj(int j) const { return D.Gat(j, j); }
  double gram(int a, int b) const { return D.Gat(a, b); }
  double logprior(int k) const { return D.logprior[k]; }
  double F(const thm5::Mdl& S) { v3::ScoreOut o = sc[omp_get_thread_num()].score(S); return D.logprior[S.size()] + o.logm; }
  double lg0(const thm5::Mdl& S) const { return st.log_gamma0(S); }
  int blk(int j) const { return st.blk[j]; }
  int pos(int j) const { return st.pos[j]; }
  double logr(int b, uint32_t code) const { return st.logr[b][code]; }
  std::vector<int> nb(int j) const { return Nb[j]; }
  int orig(int j) const { return D.orig[j]; }
};

// [[Rcpp::export]]
List thm5_scan_v3(SEXP setup_ptr, IntegerVector S0x, int ls0_cap, std::string outdir, bool do_trap, int threads) {
  HPtr h = get_holder(setup_ptr);
  if (!h->has_start || !h->has_graph) stop("setup holder has no start/graph");
  omp_set_num_threads(threads);
  const Data& D = *h->D; const Start& st = *h->st;
  thm5::Inputs in;
  in.S0 = thm5::sorted(to_internal(D, S0x));
  ModeResult m = start_mode(st, 1000000, true);
  in.mode = thm5::sorted(m.S);
  Engine E(D, st, h->Nb, h->B);   // no ledger, cache or variate source: local_search only scores (eval) deterministically
  LocalArchive A0 = E.local_search(m.S, ls0_cap, 0, true, -1, PH_LS0);
  in.ls0_models.push_back(thm5::sorted(A0.centre)); in.ls0_F_stored.push_back(A0.centre_F);
  for (size_t i = 0; i < A0.path.size(); ++i) { in.ls0_models.push_back(thm5::sorted(A0.path[i])); in.ls0_F_stored.push_back(A0.path_F[i]); }
  in.do_trap = do_trap;
  V3Adapter ad(D, st, h->Nb);
  thm5::Scan<V3Adapter> S(ad, in, outdir);
  S.run();
  List path; for (auto& P : A0.path) path.push_back(to_orig(D, P));
  return List::create(_["mode"] = to_orig(D, m.S), _["mode_lg0"] = m.lg0, _["ls0_centre_F"] = A0.centre_F, _["ls0_moves"] = A0.moves,
                      _["ls0_termination"] = A0.termination, _["ls0_returned"] = to_orig(D, A0.returned), _["ls0_returned_F"] = A0.returned_F,
                      _["ls0_path"] = path, _["ls0_path_F"] = NumericVector(A0.path_F.begin(), A0.path_F.end()), _["ls0_n_eval"] = (double)A0.n_eval,
                      _["ls0_local_limit"] = A0.local_limit, _["ls0_cap"] = ls0_cap, _["K"] = D.K, _["B"] = h->B);
}


#include <Rcpp.h>
#ifdef RCPP_USE_GLOBAL_ROSTREAM
Rcpp::Rostream<true>&  Rcpp::Rcout = Rcpp::Rcpp_cout_get();
Rcpp::Rostream<false>& Rcpp::Rcerr = Rcpp::Rcpp_cerr_get();
#endif

// t5_exact_count
List t5_exact_count(double n_, double p_, double N0, double H0);
RcppExport SEXP sourceCpp_1_t5_exact_count(SEXP n_SEXP, SEXP p_SEXP, SEXP N0SEXP, SEXP H0SEXP) {
BEGIN_RCPP
    Rcpp::RObject rcpp_result_gen;
    Rcpp::RNGScope rcpp_rngScope_gen;
    Rcpp::traits::input_parameter< double >::type n_(n_SEXP);
    Rcpp::traits::input_parameter< double >::type p_(p_SEXP);
    Rcpp::traits::input_parameter< double >::type N0(N0SEXP);
    Rcpp::traits::input_parameter< double >::type H0(H0SEXP);
    rcpp_result_gen = Rcpp::wrap(t5_exact_count(n_, p_, N0, H0));
    return rcpp_result_gen;
END_RCPP
}
// t5_context
List t5_context(NumericMatrix X, NumericVector y, IntegerVector orig, bool return_gram);
RcppExport SEXP sourceCpp_1_t5_context(SEXP XSEXP, SEXP ySEXP, SEXP origSEXP, SEXP return_gramSEXP) {
BEGIN_RCPP
    Rcpp::RObject rcpp_result_gen;
    Rcpp::RNGScope rcpp_rngScope_gen;
    Rcpp::traits::input_parameter< NumericMatrix >::type X(XSEXP);
    Rcpp::traits::input_parameter< NumericVector >::type y(ySEXP);
    Rcpp::traits::input_parameter< IntegerVector >::type orig(origSEXP);
    Rcpp::traits::input_parameter< bool >::type return_gram(return_gramSEXP);
    rcpp_result_gen = Rcpp::wrap(t5_context(X, y, orig, return_gram));
    return rcpp_result_gen;
END_RCPP
}
// t5_score
List t5_score(SEXP ctx, SEXP S);
RcppExport SEXP sourceCpp_1_t5_score(SEXP ctxSEXP, SEXP SSEXP) {
BEGIN_RCPP
    Rcpp::RObject rcpp_result_gen;
    Rcpp::RNGScope rcpp_rngScope_gen;
    Rcpp::traits::input_parameter< SEXP >::type ctx(ctxSEXP);
    Rcpp::traits::input_parameter< SEXP >::type S(SSEXP);
    rcpp_result_gen = Rcpp::wrap(t5_score(ctx, S));
    return rcpp_result_gen;
END_RCPP
}
// t5_setup
List t5_setup(SEXP ctx, int B);
RcppExport SEXP sourceCpp_1_t5_setup(SEXP ctxSEXP, SEXP BSEXP) {
BEGIN_RCPP
    Rcpp::RObject rcpp_result_gen;
    Rcpp::RNGScope rcpp_rngScope_gen;
    Rcpp::traits::input_parameter< SEXP >::type ctx(ctxSEXP);
    Rcpp::traits::input_parameter< int >::type B(BSEXP);
    rcpp_result_gen = Rcpp::wrap(t5_setup(ctx, B));
    return rcpp_result_gen;
END_RCPP
}
// thm5_mode_size
int thm5_mode_size(SEXP setup_ptr);
RcppExport SEXP sourceCpp_1_thm5_mode_size(SEXP setup_ptrSEXP) {
BEGIN_RCPP
    Rcpp::RObject rcpp_result_gen;
    Rcpp::RNGScope rcpp_rngScope_gen;
    Rcpp::traits::input_parameter< SEXP >::type setup_ptr(setup_ptrSEXP);
    rcpp_result_gen = Rcpp::wrap(thm5_mode_size(setup_ptr));
    return rcpp_result_gen;
END_RCPP
}
// thm5_scan_v3
List thm5_scan_v3(SEXP setup_ptr, IntegerVector S0x, int ls0_cap, std::string outdir, bool do_trap, int threads);
RcppExport SEXP sourceCpp_1_thm5_scan_v3(SEXP setup_ptrSEXP, SEXP S0xSEXP, SEXP ls0_capSEXP, SEXP outdirSEXP, SEXP do_trapSEXP, SEXP threadsSEXP) {
BEGIN_RCPP
    Rcpp::RObject rcpp_result_gen;
    Rcpp::RNGScope rcpp_rngScope_gen;
    Rcpp::traits::input_parameter< SEXP >::type setup_ptr(setup_ptrSEXP);
    Rcpp::traits::input_parameter< IntegerVector >::type S0x(S0xSEXP);
    Rcpp::traits::input_parameter< int >::type ls0_cap(ls0_capSEXP);
    Rcpp::traits::input_parameter< std::string >::type outdir(outdirSEXP);
    Rcpp::traits::input_parameter< bool >::type do_trap(do_trapSEXP);
    Rcpp::traits::input_parameter< int >::type threads(threadsSEXP);
    rcpp_result_gen = Rcpp::wrap(thm5_scan_v3(setup_ptr, S0x, ls0_cap, outdir, do_trap, threads));
    return rcpp_result_gen;
END_RCPP
}
