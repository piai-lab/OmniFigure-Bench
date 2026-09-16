# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE,
  message=FALSE,
  fig.align='center'
)

library(viridis)
library(ggplot2)

dsub <- read.csv(gzfile("data/001-dsub.gz"), check.names=FALSE)

ggplot(data.frame(x = rnorm(10000), y = rnorm(10000)), aes(x = x, y = y)) +
  geom_hex() +
  scale_fill_viridis(option='C') +
  theme_minimal()

library(viridis)
colors = viridis(3)

# basic plot
library(ggplot2)
ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 6) +
  scale_color_manual(values = colors) +
  theme_minimal()

# load libraries
library(viridis)
library(ggplot2)

# create dataframe
dsub <- subset(diamonds, x > 5 & x < 6 & y > 5 & y < 6)
dsub$diff <- with(dsub, sqrt(abs(x - y)) * sign(x - y))

# create plot with Turbo color palette
ggplot(dsub, aes(x, y, colour = diff)) +
  geom_point() +
  scale_color_viridis(option='turbo') +
  theme_minimal()

library(viridis)
x <- y <- seq(-8*pi, 8*pi, len = 40)
r <- sqrt(outer(x^2, y^2, "+"))
filled.contour(
  cos(r^2)*exp(-r/(2*pi)), 
  axes=FALSE,
  color.palette=magma,
  asp=1
)

library(viridis)
library(lattice)
levelplot(volcano, col.regions = mako(100))