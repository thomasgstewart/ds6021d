set.seed(6021)

# Pure-R version of external_data used only to generate sysdata
external_data_r <- function(n) {
    d <- 25L
    X <- array(rnorm(d * n), dim = c(n, d))
    y <- rowSums(X[, 1:2]) + rnorm(n)
    cbind(y, X) |> as.data.frame() |> setNames(c("y", paste0("x", 1:25)))
}

td   <- vector("list", 100L)
beta <- vector("list", 100L)

for (i in seq_len(100L)) {
    td[[i]]   <- external_data_r(100)
    beta[[i]] <- lm(y ~ ., data = td[[i]]) |> coef()
}

save(td, beta,
     file     = file.path("..", "R", "sysdata.rda"),
     compress = "xz")

message("sysdata.rda written successfully.")
