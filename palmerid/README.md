# palmerid

`palmerid` identifies Adelie, Chinstrap, and Gentoo penguins from bill length,
bill depth, right flipper length, and body mass. It ships the fitted model used
by the companion BIO215 Shiny application.

## Install from GitHub

Install the package from its subdirectory in the public repository.

```r
install.packages("remotes")
remotes::install_github("be-neuroflow/bio215tools", subdir = "palmerid")
```

For the unpacked project, run `R CMD INSTALL palmerid` from the project root.

## Predict species

```r
library(palmerid)
toy <- read.csv(system.file("extdata", "example_penguins.csv", package = "palmerid"))
classify_penguins(toy)
round(predict_penguin_probabilities(toy), 3)
```

The required columns are `bill_length_mm`, `bill_depth_mm`, `flipper_length_mm`,
and `body_mass_g`. Use positive numeric values in the specified units. Extra
columns are ignored and predictions preserve input row order. The three toy
rows illustrate the expected input format. See `?classify_penguins` for details.

## Model evaluation

The performance figure uses a locked, stratified holdout from the same data
collection. One-vs-rest AUROC and average precision quantify discrimination.
The confusion matrix displays the categories returned by the package.

![Test ROC and precision-recall curves, and confusion matrix.](inst/extdata/model-performance.png)

These data represent adult penguins from three Palmer Archipelago islands.
Scores describe classification among the three represented species. Performance
on external populations, other species and juvenile birds remains unmeasured.

Data: [Kaggle release](https://www.kaggle.com/datasets/parulpandey/palmer-archipelago-antarctica-penguin-data),
[Palmer Penguins original study](https://doi.org/10.1371/journal.pone.0090081), and
[Palmer Penguins data documentation](https://allisonhorst.github.io/palmerpenguins/).
