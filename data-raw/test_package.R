library(ds6021d)

stopifnot(is.function(external_data))
stopifnot(length(td) == 100)
stopifnot(length(m) == 100)

# beta must NOT be in the exported namespace
stopifnot(!("beta" %in% ls("package:ds6021d")))

# external_data returns correct shape
d <- external_data(50)
stopifnot(nrow(d) == 50, ncol(d) == 26)
stopifnot(names(d)[1] == "y", names(d)[2] == "x1", names(d)[26] == "x25")

# td has correct structure
stopifnot(nrow(td[[1]]) == 100, ncol(td[[1]]) == 26)
stopifnot(nrow(td[[100]]) == 100)

# m[[i]] predictions match lm on td[[i]]
ref <- predict(lm(y ~ ., data = td[[1]]), newdata = td[[1]])
got <- m[[1]](td[[1]])
stopifnot(max(abs(ref - got)) < 1e-10)

# Each m[[i]] uses its own beta
p1 <- m[[1]](td[[2]])
p2 <- m[[2]](td[[2]])
stopifnot(!isTRUE(all.equal(p1, p2)))

cat("All checks passed.\n")
