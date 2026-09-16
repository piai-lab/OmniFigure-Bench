# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

library(ggplot2)
library(hrbrthemes)

mtcars <- read.csv(gzfile("data/001-mtcars.gz"), check.names=FALSE)


mpg <- read.csv(gzfile("data/002-mpg.gz"), check.names=FALSE)

ggplot(mtcars, aes(x=mpg, y=disp)) + geom_point() + theme_ipsum()

ggplot(mtcars, aes(x=mpg, y=disp)) +
  geom_point() +
  theme_ipsum_rc(base_family = "serif", base_size = 14)