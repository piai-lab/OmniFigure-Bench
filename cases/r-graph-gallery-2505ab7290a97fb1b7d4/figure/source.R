# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# The mtcars dataset:
data <- as.matrix(mtcars)

# Default Heatmap
heatmap(data)

# No dendrogram nor reordering for neither column or row
heatmap(data, Colv = NA, Rowv = NA, scale="column")

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)
