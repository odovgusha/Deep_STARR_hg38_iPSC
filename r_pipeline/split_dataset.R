split_data <- function(df) {
  idx <- sample(1:nrow(df))
  n <- length(idx)
  train <- df[idx[1:floor(0.78*n)],]
  val   <- df[idx[(floor(0.78*n)+1):floor(0.89*n)],]
  test  <- df[idx[(floor(0.89*n)+1):n],]

  list(train=train, val=val, test=test)
}
