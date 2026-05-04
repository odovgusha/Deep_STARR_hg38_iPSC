source("r_pipeline/utils.R")
source("r_pipeline/load_data.R")
source("r_pipeline/preprocess_regions.R")
source("r_pipeline/build_dataset.R")
source("r_pipeline/split_dataset.R")
source("r_pipeline/export_data.R")

data <- load_all_data()
filtered <- filter_counts(data$counts)

dataset <- build_dataset(data$starr, filtered)

aug <- augment_reverse_complement(dataset$sequence, dataset$activity)
dataset$sequence <- aug$sequences
dataset$activity <- aug$labels

splits <- split_data(dataset)
export_all(splits)
