suppressMessages(source("harness/generate.R")); source("harness/methods.R")
st <- read_settings("specs/settings.tsv")
reps <- 1:300
codes <- vapply(S1S2_METHODS, function(m) m$code, numeric(1))
ds <- unlist(lapply(seq_len(nrow(st)), function(i) data_seed_of(st$suite[i], st$cell[i], reps)))
all_ms <- sort(unique(as.vector(outer(ds, 1e7*codes, "+"))))
x1 <- unlist(lapply(seq_len(nrow(st)), function(i) data_seed_of(st$suite[i], st$cell[i], 141:200)))
x1ms <- x1 + 1e7*codes[["smcbvs"]]
x3 <- x1ms + 5e6
cat("codes:", paste(names(codes), codes, collapse=" "), "\n")
cat("X3 seeds:", length(x3), " collide with ANY method seed (settings x reps 1..300 x all methods):", sum(x3 %in% all_ms), " max:", max(x3), " < 2^31-1:", max(x3) < 2^31-1, "\n")
cat("data seeds in range of X3 seeds:", sum(x3 %in% ds), "\n")
