penguin_features <- c("bill_length_mm", "bill_depth_mm",
                      "flipper_length_mm", "body_mass_g")

validate_measurements <- function(newdata) {
  if (!is.data.frame(newdata)) {
    stop("Input must be a data.frame with the four measurement columns.", call. = FALSE)
  }
  missing <- setdiff(penguin_features, names(newdata))
  if (length(missing)) {
    stop("Missing measurement columns: ", paste(missing, collapse = ", "), ".",
         call. = FALSE)
  }
  repeated <- intersect(names(newdata)[duplicated(names(newdata))], penguin_features)
  if (length(repeated)) {
    stop("Repeated measurement columns: ", paste(repeated, collapse = ", "), ".",
         call. = FALSE)
  }
  values <- newdata[, penguin_features, drop = FALSE]
  for (name in names(values)) {
    column <- values[[name]]
    if (!is.numeric(column) || is.complex(column) || !is.null(dim(column)) ||
        inherits(column, "Date")) {
      stop("Column '", name, "' must contain numeric measurements.", call. = FALSE)
    }
    bad <- which(!is.finite(column) | column <= 0)
    if (length(bad)) {
      displayed <- paste(utils::head(bad, 5), collapse = ", ")
      stop("Column '", name, "' requires finite positive values (row(s) ", displayed,
           if (length(bad) > 5) ", ..." else "", ").", call. = FALSE)
    }
  }
  values
}

model_measurements <- function(values, strategy) {
  if (identical(strategy, "ratio_lda")) {
    values$log_bill_ratio <- log(values$bill_length_mm) - log(values$bill_depth_mm)
    # Use fixed units to make the length-to-length ratio dimensionless.
    values$log_flipper_bill_ratio <- log(values$flipper_length_mm) - log(values$bill_length_mm)
  }
  values
}

predict_probabilities_with_model <- function(model, newdata) {
  values <- validate_measurements(newdata)
  if (nrow(values) == 0L) {
    return(matrix(numeric(), nrow = 0L, ncol = length(model$classes),
                  dimnames = list(NULL, model$classes)))
  }
  if (identical(model$strategy, "majority")) {
    return(matrix(rep(model$prior, each = nrow(values)), nrow = nrow(values),
                  dimnames = list(rownames(values), model$classes)))
  }
  loadNamespace("MASS")
  posterior <- stats::predict(model$fit, model_measurements(values, model$strategy))$posterior
  if (any(!is.finite(posterior))) {
    stop("Model scores are undefined for these measurements. Check the values and units.",
         call. = FALSE)
  }
  posterior[, model$classes, drop = FALSE]
}

predict_with_model <- function(model, newdata) {
  posterior <- predict_probabilities_with_model(model, newdata)
  if (!nrow(posterior)) return(character())
  colnames(posterior)[max.col(posterior, ties.method = "first")]
}

