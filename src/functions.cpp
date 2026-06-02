#include <Rcpp.h>
#include <string>
using namespace Rcpp;

//' Generate an external dataset
//'
//' @param n Integer. Number of observations to generate.
//' @return A \code{data.frame} with columns \code{y}, \code{x1}, ..., \code{x25}.
//' @export
// [[Rcpp::export]]
DataFrame external_data(int n) {
    RNGScope rng;
    const int d = 25;

    // Fill column-major like R's array(rnorm(d*n), dim=c(n,d))
    NumericVector rvals = rnorm(d * n, 0.0, 1.0);

    NumericVector eps = rnorm(n, 0.0, 1.0);
    NumericVector y(n);
    for (int i = 0; i < n; i++)
        y[i] = rvals[i] + rvals[n + i] + eps[i];   // col 0 + col 1 + noise

    List out(d + 1);
    CharacterVector nms(d + 1);
    out[0] = y;
    nms[0] = "y";
    for (int j = 0; j < d; j++) {
        NumericVector col(n);
        for (int i = 0; i < n; i++) col[i] = rvals[j * n + i];
        out[j + 1] = col;
        nms[j + 1] = std::string("x") + std::to_string(j + 1);
    }

    out.attr("names")     = nms;
    out.attr("class")     = CharacterVector::create("data.frame");
    out.attr("row.names") = IntegerVector::create(NA_INTEGER, -n);
    return DataFrame(out);
}

// [[Rcpp::export]]
NumericVector predict_linear_cpp(NumericMatrix X0, NumericVector beta) {
    int n = X0.nrow(), p = X0.ncol();
    NumericVector result(n, 0.0);
    for (int i = 0; i < n; i++) {
        double s = 0.0;
        for (int j = 0; j < p; j++) s += X0(i, j) * beta[j];
        result[i] = s;
    }
    return result;
}
