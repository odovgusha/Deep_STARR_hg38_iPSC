library(Biostrings)

write_fasta <- function(df, file) {
  seqs <- DNAStringSet(df$sequence)
  names(seqs) <- paste0(df$chr, ":", df$start, "-", df$end)
  writeXStringSet(seqs, filepath = file)
}

export_all <- function(splits) {
  write.csv(splits$train, "data/processed/train.csv", row.names=FALSE)
  write.csv(splits$val,   "data/processed/val.csv", row.names=FALSE)
  write.csv(splits$test,  "data/processed/test.csv", row.names=FALSE)

  write_fasta(splits$train, "data/fasta/train.fa")
  write_fasta(splits$val,   "data/fasta/val.fa")
  write_fasta(splits$test,  "data/fasta/test.fa")
}
