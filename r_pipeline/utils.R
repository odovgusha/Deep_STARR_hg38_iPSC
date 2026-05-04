library(GenomicRanges)
library(BSgenome.Hsapiens.UCSC.hg38)
library(Biostrings)

compute_activity <- function(input, output) {
  log2(output + 1) - log2(input + 1)
}

augment_reverse_complement <- function(seqs, labels) {
  rc_seqs <- reverseComplement(DNAStringSet(seqs))
  list(
    sequences = c(seqs, as.character(rc_seqs)),
    labels = c(labels, labels)
  )
}

split_dataset <- function(n, train_frac = 0.78, val_frac = 0.11) {
  idx <- sample(1:n)
  train_end <- floor(train_frac * n)
  val_end <- floor((train_frac + val_frac) * n)

  list(
    train = idx[1:train_end],
    val   = idx[(train_end + 1):val_end],
    test  = idx[(val_end + 1):n]
  )
}
