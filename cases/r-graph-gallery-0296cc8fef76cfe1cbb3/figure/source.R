# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning = FALSE,
  message = FALSE,
  fig.align = "center"
)

# load necessary libraries
library(paletteer)
library(tidyverse)

# load the data
data <- read.csv("data/001-simple-barplot.csv.gz")
data$name <- factor(data$name, levels = rev(data$name))
data <- mutate(data, name = fct_reorder(name, value))

# create the bar plot
ggplot(data, aes(x = value, y = name, fill = name)) +
  geom_col() +
  scale_fill_paletteer_d("PrettyCols::PurpleTangerines") +
  theme_minimal() +
  theme(
    axis.title.x = element_blank(),
    axis.title.y = element_blank(),
    legend.position = "none"
  )

# load the library
library(paletteer)

# get the palette
my_colors <- paletteer::paletteer_d("lisa::FridaKahlo")

# use colors in a plot
barplot(1:length(my_colors), col = my_colors)

# load required libraries
library(ggplot2)
library(paletteer)
library(reshape2)

# create a sample matrix to simulate data
set.seed(123)
data_matrix <- matrix(runif(625, min = 0, max = 1), nrow = 25, ncol = 25)
rownames(data_matrix) <- rev(LETTERS[1:25])
colnames(data_matrix) <- LETTERS[1:25]
data <- melt(data_matrix)

# create the heatmap
ggplot(data, aes(x = Var2, y = Var1, fill = value)) +
  geom_tile() +
  scale_fill_paletteer_c("pals::coolwarm") +
  labs(x = NULL, y = NULL) +
  theme_minimal()

# load the library
library(paletteer)
library(ggplot2)

# create some data
data <- data.frame(x = 1:10, y = 1:10, z = 1:10)

# create a plot
ggplot(data, aes(x, y, fill = z)) +
  geom_tile() +
  scale_fill_paletteer_c("grDevices::Purple-Yellow") +
  theme_minimal()

# load the library
library(paletteer)
library(ggplot2)

# create some data
data <- data.frame(
  x = rnorm(20),
  y = rnorm(20),
  z = rep(LETTERS[1:4], 5)
)

# create a plot
ggplot(data, aes(x, y, fill = z)) +
  geom_point(size = 10, shape = 21) +
  scale_fill_paletteer_d("nbapalettes::supersonics_holiday") +
  theme_minimal()