# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center")

library(ggplot2)
library(ggthemes)

iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)

p <- ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width, color = Species)) +
  geom_point(size = 4)
p + theme_economist() + scale_color_economist()

library(ggplot2)
library(ggthemes)

p <- ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width, color = Species, shape = Species)) +
  geom_point(size = 4) +
  labs(
    title = "Sepal Length vs Sepal Width by Species",
    x = "Sepal Length (cm)",
    y = "Sepal Width (cm)",
    caption = "Data source: Iris dataset"
  )

p + theme_economist()