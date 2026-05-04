library(BSgenome.Hsapiens.UCSC.hg38)

extract_sequences <- function(regions) {
  getSeq(BSgenome.Hsapiens.UCSC.hg38, regions)
}

build_dataset <- function(regions, counts) {
  sequences <- extract_sequences(regions)
  activity <- log2(counts$output + 1) - log2(counts$input + 1)

  data.frame(
    chr = seqnames(regions),
    start = start(regions),
    end = end(regions),
    sequence = as.character(sequences),
    activity = activity
  )
}
