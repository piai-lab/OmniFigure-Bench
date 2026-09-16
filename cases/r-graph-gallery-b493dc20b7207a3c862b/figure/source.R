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

library(hrbrthemes)
df = data.frame(x1 = 1,
                y1 = rnorm(10),
                x2 = 2,
                y2 = rnorm(10),
                lab = state.name[1:10])

ggplot(df, aes(x1, y1, xend = x2, yend = y2, label = lab, col = lab)) +
  geom_segment(size = 0.5) +
  guides(color = "none") + # remove legend
  theme_bw() + # change background color and overall theme
  geom_text_repel(nudge_x = -0.2, direction = "y", hjust = "right") +
  geom_text_repel(aes(x2, y2), nudge_x = 0.1, direction = "y", hjust = "left")

mtcars$car = rownames(mtcars)

ggplot(mtcars, aes(wt, mpg, label = car)) +
  geom_point(color = "red") +
  geom_text_repel(color = "white",     # text color
                  bg.color = "grey30", # shadow color
                  bg.r = 0.12)          # shadow radius