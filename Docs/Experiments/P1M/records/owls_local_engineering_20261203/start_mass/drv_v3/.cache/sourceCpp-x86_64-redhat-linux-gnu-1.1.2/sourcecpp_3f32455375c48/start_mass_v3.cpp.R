`.sourceCpp_1_DLLInfo` <- dyn.load('/home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass/drv_v3/.cache/sourceCpp-x86_64-redhat-linux-gnu-1.1.2/sourcecpp_3f32455375c48/sourceCpp_3.so')

cpp_exact_count <- Rcpp:::sourceCppFunction(function(n_, p_, N0, H0) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_exact_count')
cpp_context <- Rcpp:::sourceCppFunction(function(X, y, orig, return_gram) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_context')
cpp_score <- Rcpp:::sourceCppFunction(function(ctx, S) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_score')
cpp_setup <- Rcpp:::sourceCppFunction(function(ctx, B) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_setup')
cpp_start_logmass <- Rcpp:::sourceCppFunction(function(start, S) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_start_logmass')
cpp_start_draw <- Rcpp:::sourceCppFunction(function(start, N, seed, stream, as_key) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_start_draw')
cpp_discrepancy <- Rcpp:::sourceCppFunction(function(start, S) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_discrepancy')
sm_start_mode <- Rcpp:::sourceCppFunction(function(start, tie_dp = TRUE) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_start_mode')
sm_chain <- Rcpp:::sourceCppFunction(function(start, Sx) {}, FALSE, `.sourceCpp_1_DLLInfo`, 'sourceCpp_1_sm_chain')

rm(`.sourceCpp_1_DLLInfo`)
