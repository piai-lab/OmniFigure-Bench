# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# The mtcars dataset:
data <- as.matrix(mtcars)

# Default Heatmap
heatmap(data)

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)
