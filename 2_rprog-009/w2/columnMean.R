columnMean <- function(x, removeNA = T){
  # x is a data.frame or matrix
  ncols <- ncol(x)
  means <- numeric(ncols)
  for (i in 1:ncols){
    means[i] <- mean(x[,i], na.rm = removeNA)
  }
  means
}