# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center", fig.showtext = TRUE)

library(showtext)
library(ggplot2)

font_add_google("Pacifico", "pacifico")
showtext_auto()


mtcars <- read.csv(gzfile("data/001-mtcars.gz"), check.names=FALSE)


mpg <- read.csv(gzfile("data/002-mpg.gz"), check.names=FALSE)

ggplot(mtcars, aes(wt, mpg)) +
   geom_point() +
   labs(title = "Custom Font Example") +
   theme(text = element_text(family = "pacifico", size = 16))

library(showtext)
font_add_google("Pacifico", "pacifico")
showtext_auto()

plot(1:10, main = "Custom Font Plot", family = "pacifico")

ggplot(mtcars, aes(wt, mpg)) +
   geom_point() +
   labs(title = "Custom Font in ggplot2") +
   theme(text = element_text(family = "roboto", size = 16))