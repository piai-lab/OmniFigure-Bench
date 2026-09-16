# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

library(ggplot2)
library(ggrepel)
mtcars <- read.csv(gzfile("data/001-mtcars.gz"), check.names=FALSE)

ggplot(mtcars, aes(wt, mpg, label = rownames(mtcars))) +
  geom_text_repel() +
  geom_point(color = 'red') +
  theme_classic(base_size = 16)

library(ggplot2)
library(ggrepel)
iris <- read.csv(gzfile("data/002-iris.gz"), check.names=FALSE)

ggplot(iris, aes(Sepal.Width, Sepal.Length, label=Species, color=Species)) +
  geom_text_repel()

library(ggplot2)
library(ggrepel)
iris <- read.csv(gzfile("data/002-iris.gz"), check.names=FALSE)

ggplot(iris, aes(Sepal.Width, Sepal.Length, label=Species, color=Species)) +
  geom_label_repel() +
  geom_point() + 
  theme_classic(base_size = 16) +
  theme(legend.position = "none") 