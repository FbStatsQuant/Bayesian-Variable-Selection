work <- "/home/fb31/BVS-wt/P1M/Experiments/S1S2"
source(file.path(work,"harness/generate.R"))
cells <- read_settings(file.path(work,"specs/settings.tsv"))
runs <- "/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs"
screen <- function(i) {
  row <- cells[i,]
  do.call(rbind,lapply(1:10,function(rep) {
    x <- readRDS(file.path(runs,row$setting_id,sprintf("rep_%03d.rds",rep)))
    truth <- x$support
    p <- x$p
    k <- length(truth)
    shift <- function(s) lbeta(1+s,p-s+p/4)-lbeta(1+s,2*p-s)
    t <- x$extra$top_models
    gaps <- c(gap=x$diag_post$logpost_S0-max(t$F),
              newgap=x$diag_post$logpost_S0+shift(k)-max(t$F+shift(t$size)))
    measure <- function(s) {
      tp <- sum(s %in% truth)
      c(exact=as.numeric(setequal(s,truth)),fp=length(s)-tp,fn=k-tp,
        f1=2*tp/(k+length(s)))
    }
    metrics <- unlist(lapply(list(m=x$selected,q=which(x$pip>0.25),h=x$summary$hpm),measure))
    stopifnot(setequal(x$selected,which(x$pip>0.5)))
    beaten <- score_error <- NA_real_
    if(rep<=5) {
      d <- gen_data(row,rep)
      stopifnot(identical(d$data_seed,x$data_seed),identical(d$support,truth))
      n <- row$n
      zX <- scale(d$X[,truth,drop=FALSE])
      zy <- scale(d$y)
      G <- crossprod(zX)
      z <- crossprod(zX,zy)
      H <- (n+1)*G + diag(k)
      Q <- sum(zy^2) - n*sum(z*solve(H,z))
      nu <- 0.01 + n/2
      logC <- 0.01*log(0.02)+lgamma(nu)-lgamma(0.01)-n/2*log(pi)
      lm <- logC - sum(log(diag(chol(H)))) + sum(log(diag(chol(G+diag(k))))) - nu*log(0.02+Q)
      sizes <- 0:min(p,n%/%2)
      lw <- -log(2)-lchoose(2*p-1,sizes)
      logNorm <- log(sum(exp(lchoose(p,sizes)+lw)))
      score_error <- abs(lm+lw[k+1]-logNorm-x$diag_post$logpost_S0)
      stopifnot(score_error < 1e-6)
      X <- d$X
      e <- d$y - drop(X[,truth,drop=FALSE] %*% d$beta[truth])
      xn <- X[,-truth,drop=FALSE]
      norm2 <- colSums(xn^2)
      indicator <- vapply(truth,function(j) {
        b <- d$beta[j]
        r <- e + b*X[,j]
        min(sum(r^2) + b^2*norm2 - 2*b*crossprod(xn,r)) < sum(e^2)
      },logical(1))
      beaten <- mean(indicator)
    }
    as.data.frame(as.list(c(metrics,gaps,beaten=beaten,score_error=score_error,sdZ=x$summary$log_Z_r_sd,
           cal=x$extra$timings$calibration,total=x$extra$timings$total,rep=rep,cell=i)))
  }))
}
results <- do.call(rbind,parallel::mclapply(seq_len(nrow(cells)),screen,mc.cores=3))
write.table(cbind(cells[results$cell,c("setting_id","suite","n","p","snr","nu","rho","beta_type")],results),
            "screen.tsv",sep="\t",quote=FALSE,row.names=FALSE)
