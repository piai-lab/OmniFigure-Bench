# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center")

library(ggplot2)
library(ggtext)


mtcars <- read.csv(gzfile("data/001-mtcars.gz"), check.names=FALSE)


mpg <- read.csv(gzfile("data/002-mpg.gz"), check.names=FALSE)

ggplot(mtcars, aes(wt, mpg)) +
  geom_point() +
  labs(
    title = "Car <span style='color:blue;'>Weight</span> vs. <span style='color:red;'>MPG</span>",
    subtitle = "Relationship between <span style='color:blue;'>**weight**</span> and <span style='color:red;'>**miles per gallon**</span>"
  ) +
  theme(
    plot.title = element_markdown(),
    plot.subtitle = element_markdown()
  )

library(ggplot2)
library(ggtext)

ggplot(mtcars, aes(wt, mpg)) +
  geom_point() +
  labs(
    title = "Car Weight vs. MPG",
    subtitle = "Relationship between <span style='color:blue;'>weight</span> and <span style='color:red;'>miles per gallon</span>"
  ) +
  theme(plot.subtitle = element_markdown())

library(ggplot2)
library(ggtext)

ggplot(mtcars, aes(wt, mpg)) +
  geom_point() +
  labs(
    title = "Car Weight vs. MPG",
    subtitle = "**Bold text**, *italic text*, and <span style='color:#72874EFF;'>**colored text**</span>"
  ) +
  theme(plot.subtitle = element_markdown())