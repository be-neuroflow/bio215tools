\name{classify_penguins}
\alias{classify_penguins}
\alias{predict_penguin_probabilities}
\title{Predict Palmer Penguin Species from External Measurements}
\usage{
classify_penguins(newdata)

predict_penguin_probabilities(newdata)
}
\arguments{
  \item{newdata}{A data frame with four uniquely named numeric columns:
  \code{bill_length_mm} (bill length in millimetres), \code{bill_depth_mm}
  (bill depth in millimetres), \code{flipper_length_mm} (right flipper length
  in millimetres), and \code{body_mass_g} (body mass in grams). Measurements
  must be positive and finite. Column order is arbitrary, extra columns are
  ignored, and missing or non-numeric measurements produce an error.}
}
\value{\code{classify_penguins()} returns a character vector in input row
order, with values \code{Adelie}, \code{Chinstrap}, or \code{Gentoo}.
\code{predict_penguin_probabilities()} returns a numeric matrix with one row
per input and columns named for those species. Exact probability ties choose
the first alphabetically ordered class. A zero-row input returns a zero-length
vector or zero-row matrix.}
\description{Predicts species within the three-class Palmer Penguins task using
the fitted morphometric model included with this package.}
\details{The model is fitted on a subset of adult penguins from three islands
in the Palmer Archipelago. Its probabilities are model scores and have not been
independently calibrated or validated for other populations or penguin species.}
\examples{
toy <- read.csv(system.file("extdata", "example_penguins.csv", package = "palmerid"))
classify_penguins(toy)
predict_penguin_probabilities(toy)
}
