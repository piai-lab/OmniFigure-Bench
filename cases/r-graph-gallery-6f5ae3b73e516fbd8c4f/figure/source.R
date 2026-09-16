# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE,
  message=FALSE,
  fig.align='center'
)

library(viridis)
library(ggplot2)

colors <- read.csv(gzfile("data/001-colors.gz"), check.names=FALSE)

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