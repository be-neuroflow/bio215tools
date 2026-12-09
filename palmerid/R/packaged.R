read_packaged_model <- function() {
  model_file <- system.file("model.rds", package = "palmerid", mustWork = TRUE)
  readRDS(model_file)
}

classify_penguins <- function(newdata) {
  predict_with_model(read_packaged_model(), newdata)
}

predict_penguin_probabilities <- function(newdata) {
  predict_probabilities_with_model(read_packaged_model(), newdata)
}
