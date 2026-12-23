# The D3 search on made-up functions f (section 3.1), and the filling of slots with reserves and restarts.
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "helpers.R"))
x <- d3_search(function(t) t); check("f(t) = t: accepted at the first midpoint 0.5", x$success && x$t == 0.5 && x$n_midpoints == 1 && nrow(x$trace) == 3)
x <- d3_search(function(t) t^4); check("f(t) = t^4: goes up, 0.5, 0.75, 0.875, 0.8125, 0.84375", x$success && identical(x$trace$t, c(0, 1, 0.5, 0.75, 0.875, 0.8125, 0.84375)) && x$f == 0.84375^4)
x <- d3_search(function(t) 1 - (1 - t)^4); check("goes down as well", x$success && x$t < 0.5 && x$f >= 0.45 && x$f <= 0.55)
check("both ends of the band are accepted", d3_search(function(t) if (t == 0.5) 0.45 else t)$t == 0.5 && d3_search(function(t) if (t == 0.5) 0.55 else t)$t == 0.5)
for (f in list(function(t) 0.45 + t / 2, function(t) 0.55 * t, function(t) 0.9, function(t) 0.1)) { x <- d3_search(f); check("invalid bracket: a failure without midpoints, both ends stored", !x$success && x$failure == "invalid bracket" && x$n_midpoints == 0 && nrow(x$trace) == 2) }
calls <- 0; x <- d3_search(function(t) { calls <<- calls + 1; as.numeric(t > 1 / 3) })
check("a jump over the band: stops after 12 midpoints", !x$success && x$n_midpoints == 12 && calls == 14 && nrow(x$trace) == 14)

ok_r <- function(bad) function(r) list(success = !(r %in% bad), t = r / 100)
slots <- function(e) unlist(lapply(e, function(x) if (x$success) x$slot)); rs <- function(e) unlist(lapply(e, function(x) if (x$success) x$r))
once <- d3_fill(list(), 20, ok_r(c(1, 4, 5)))
check("3 failures: the slots are r = 2, 3, 6, ..., 23, three reserves used", identical(as.integer(rs(once)), c(2:3, 6:23)) && identical(slots(once), 1:20) && sum(sapply(once, `[[`, "reserve")) == 3)
seen <- integer(0); ev <- function(r) { seen <<- c(seen, r); ok_r(c(1, 4, 5))(r) }
gate <- d3_fill(list(), 1, ev); check("gate: stops after the first success (r = 2)", length(gate) == 2 && rs(gate) == 2)
file <- tempfile(); write_json(list(entries = gate), file); back <- jsonlite::fromJSON(file, simplifyVector = FALSE)$entries
two <- d3_fill(back, 20, ev)
check("continued from the file: same slots, nothing computed twice", identical(rs(two), rs(once)) && identical(slots(two), slots(once)) && identical(seen, 1:23))
check("a second call does nothing", { seen <- integer(0); identical(d3_fill(two, 20, ev), two) && !length(seen) })
saved <- 0; short <- d3_fill(list(), 20, ok_r(5:40), function(e) saved <<- saved + 1)
check("reserves run out: 40 tried, 4 data sets, saved after each", length(short) == 40 && length(rs(short)) == 4 && saved == 40)
finish()
