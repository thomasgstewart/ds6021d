#' @useDynLib ds6021d, .registration = TRUE
#' @importFrom Rcpp sourceCpp
NULL

# Build m: each closure captures its index i and looks up beta lazily from
# the package namespace (sysdata) so beta is never in the exported namespace.
m <- lapply(seq_len(100L), function(i) {
    force(i)
    function(d) {
        X0 <- model.matrix(
            y ~ x1+x2+x3+x4+x5+x6+x7+x8+x9+x10+
                x11+x12+x13+x14+x15+x16+x17+x18+x19+x20+
                x21+x22+x23+x24+x25, d)
        predict_linear_cpp(X0, beta[[i]])
    }
})
