# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

library(ggplot2)
library(geomtextpath)
library(hrbrthemes)
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)
ggplot(iris, aes(x = Sepal.Length, colour = Species, label = Species)) +
  geom_textdensity(size = 6, fontface = 2, hjust = 0.2, vjust = 0.3) +
  theme(legend.position = "none") + theme_bw()

library(ggplot2)
library(geomtextpath)

t = seq(5, -1, length.out = 1000) * pi
spiral = data.frame(x    = sin(t) * 1:1000, 
                    y    = cos(t) * 1:1000,
                    text = paste("From elegant bar charts to mesmerizing scatterplots,",
                                 "crafting stunning visualizations in R is powerful,",
                                 "you can bring your data to life, revealing insights.")
                     )

ggplot(spiral, aes(x, y, label = text)) +
  geom_textpath(size = 5, vjust = 1, text_only = TRUE)

ggplot(spiral, aes(x, y, label = text)) + 
  geom_labelpath(size = 5, fill = "#F6F6FF", hjust = 0.55)