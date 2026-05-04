filter_counts <- function(counts) {
  counts[counts$output > 5 & counts$input > 1, ]
}
