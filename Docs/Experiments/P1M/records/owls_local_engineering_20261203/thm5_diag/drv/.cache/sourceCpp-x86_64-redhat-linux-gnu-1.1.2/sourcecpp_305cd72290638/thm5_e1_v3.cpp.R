`.sourceCpp_1_DLLInfo` <- dyn.load('/home/fb31/Bayesian-Variable-Selection/_local/engineering/thm5_diag/drv/.cache/sourceCpp-x86_64-redhat-linux-gnu-1.1.2/sourcecpp_305cd72290638/sourceCpp_2.so')

cpp_exact_count <- Rcpp:::sourceCppFunction(function(n_, p_, N0, H0) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_t5_exact_count')
cpp_context <- Rcpp:::sourceCppFunction(function(X, y, orig, return_gram) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_t5_context')
cpp_score <- Rcpp:::sourceCppFunction(function(ctx, S) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_t5_score')
cpp_setup <- Rcpp:::sourceCppFunction(function(ctx, B) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_t5_setup')
thm5_mode_size <- Rcpp:::sourceCppFunction(function(setup_ptr) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_thm5_mode_size')
thm5_scan_v3 <- Rcpp:::sourceCppFunction(function(setup_ptr, S0x, ls0_cap, outdir, do_trap, threads) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_thm5_scan_v3')

rm(`.sourceCpp_1_DLLInfo`)
