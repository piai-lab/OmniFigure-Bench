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

# Create a new columns with the label only for row 2,3 and 14
mtcars$car = ""
idx_to_label = c(2, 20, 14)
mtcars$car[idx_to_label] = rownames(mtcars)[idx_to_label]

# Display the result
ggplot(mtcars, aes(wt, mpg, label = car)) +
  geom_text_repel() +
  geom_point(color = ifelse(mtcars$car == "", "grey50", "red"))

library(ggplot2)
library(ggrepel)
iris <- read.csv(gzfile("data/002-iris.gz"), check.names=FALSE)

ggplot(iris, aes(Sepal.Width, Sepal.Length, label=Species, color=Species)) +
  geom_text_repel(max.overlaps=nrow(iris)) + # ensure all data points are displayed
  geom_point() + 
  theme_classic(base_size = 10) +
  theme(legend.position = "none") 