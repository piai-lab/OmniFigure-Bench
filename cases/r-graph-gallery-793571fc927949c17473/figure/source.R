# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# Install the packages if not already done
# install.packages("ggplot2")
# install.packages("geomtextpath")

# Load the package
library(ggplot2)
library(geomtextpath)
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)

ggplot(iris, aes(x = Sepal.Length, fill = Species)) +
  geom_density() +
  theme(legend.position = "none")