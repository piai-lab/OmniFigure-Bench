# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE,
  message=FALSE,
  fig.align='center'
)

library(RColorBrewer)
colors = brewer.pal(n = 8, name = "PuOr")

# basic plot
library(ggplot2)

colors <- read.csv(gzfile("data/001-colors.gz"), check.names=FALSE)

ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_manual(values = colors) +
  theme_minimal()