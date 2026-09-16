# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE, fig.align='center')
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)
iris <- do.call(rbind, replicate(4, iris, simplify = FALSE))
iris$Sepal.Length <- iris$Sepal.Length + rnorm(nrow(iris), 0, 0.2)

library(ggplot2)
library(ggbeeswarm)

# Create a simple beeswarm plot
ggplot(iris, aes(x = Species, y = Sepal.Length, colour=Species)) +
  geom_beeswarm() +
  theme_minimal() +
  scale_color_manual(values = c("#00AFBB", "#E7B800", "#FC4E07"))

library(ggplot2)
library(ggbeeswarm)

ggplot(iris, aes(x = Species, y = Sepal.Length, colour=Species)) +
  geom_beeswarm()

ggplot(iris, aes(x = Species, y = Sepal.Length, colour=Species)) +
  geom_beeswarm() +
  theme_minimal() +
  scale_color_manual(values = c("#00AFBB", "#E7B800", "#FC4E07"))

ggplot(iris, aes(x = Species, y = Sepal.Length, colour=Species)) +
  geom_beeswarm(size=3) +
  theme_minimal()

ggplot(iris, aes(x = Species, y = Sepal.Length, colour=Species)) +
  geom_beeswarm(method = "center") +
  theme_minimal()

ggplot(iris, aes(x = Species, y = Sepal.Length, colour=Species)) +
  geom_beeswarm(side = -1L) +
  theme_minimal()