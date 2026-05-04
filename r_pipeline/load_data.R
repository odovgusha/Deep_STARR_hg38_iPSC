library(rtracklayer)

load_all_data <- function() {
  gtf <- import("data/raw/gencode.gtf")
  starr <- import("data/raw/starr.bed")
  atac  <- import("data/raw/atac.bed")
  counts <- read.table("data/raw/counts.txt", header = TRUE)

  list(gtf=gtf, starr=starr, atac=atac, counts=counts)
}
