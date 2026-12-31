futility_threshold <- function(sig, csb, tau, cfbinterval) {
  # 2025-05-27
  # Jiangtao Gou
  # futility_threshold(sig = 0.025, csb = 0.0125, tau = 0.1, cfbinterval = c(0.2, 0.8))
  target_cfb <- function(cfb, sig, csb, tau) {
    corrmat <- matrix(c(1, tau, tau, 1), 2, 2)
    lowerB <- c(qnorm(1-cfb), qnorm(1-sig))
    upperB <- c(qnorm(1-csb), 1000)
    rslt <- csb + mvtnorm::pmvnorm(lower = lowerB, upper = upperB, 
                                   mean = c(0,0), sigma = corrmat, 
                                   algorithm = GenzBretz())
    return (rslt[1] - sig)
  }
  #
  myinterval <- cfbinterval
  result <- stats::uniroot(f = target_cfb, interval = myinterval,
                    tol = .Machine$double.eps^0.8, maxiter = 1000, 
                    sig = sig, csb = csb, tau = tau)
  exact_cfb <- result$root
  approx_cfb <- stats::pnorm(sqrt(1-tau^2) * stats::qnorm(1 - csb/sig + stats::pnorm((tau*stats::dnorm(stats::qnorm(1-sig))/sig - stats::qnorm(1-csb))/sqrt(1-tau^2))  ) - tau* stats::dnorm(stats::qnorm(1-sig))/sig )
  #
  cfb <- exact_cfb
  #
  corrmat <- matrix(c(1, tau, tau, 1), 2, 2)
  lowerB <- c(qnorm(1-cfb), qnorm(1-sig))
  upperB <- c(qnorm(1-csb), 1000)
  err_e <- csb + mvtnorm::pmvnorm(lower = lowerB, upper = upperB, 
                                  mean = c(0,0), sigma = corrmat, 
                                  algorithm = GenzBretz())
  err_ex <- err_e[1]
  #
  cfb <- approx_cfb
  lowerB <- c(qnorm(1-cfb), qnorm(1-sig))
  upperB <- c(qnorm(1-csb), 1000)
  err_a <- csb + mvtnorm::pmvnorm(lower = lowerB, upper = upperB, 
                                  mean = c(0,0), sigma = corrmat, 
                                  algorithm = GenzBretz())
  err_ap <- err_a[1]
  #
  return (list(exact_cfb = exact_cfb, approx_cfb = approx_cfb, exact_err = err_ex, approx_err = err_ap))
}

