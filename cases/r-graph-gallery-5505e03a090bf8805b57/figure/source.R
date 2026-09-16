# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning = FALSE, 
  message = FALSE,
  fig.align = "center"
)

library(grid)
library(ggnewscale)
library(ggtext)
library(tidyverse)
library(shadowtext)
library(patchwork)

# First, define colors.
BROWN <- "#AD8C97"
BROWN_DARKER <- "#7d3a46"
GREEN <- "#2FC1D3"
BLUE <- "#076FA1"
GREY <- "#C7C9CB"
GREY_DARKER <- "#5C5B5D"
RED <- "#E3120B"

regions <- c(
  "Sub-Saharan Africa", 
  "Asia and the Pacific", 
  "Latin America and the Caribbean"
)

line_data <- data.frame(
  year = rep(c(2008, 2012, 2016, 2020), 3),
  percent = c(25.5, 21, 22.2, 24, 13.5, 9.5, 7.5, 5.5,10, 9, 7.5, 5.8),
  region = factor(rep(regions, each = 4), levels = regions)
)

line_labels<- data.frame(
  labels = c("Sub-Saharan Africa", "Asia and the Pacific", "Latin America and\nthe Caribbean"),
  x = c(2007.9, 2010, 2007.9),
  y = c(27, 13, 5.8),
  color = c(BLUE, GREEN, BROWN_DARKER)
)

regions <- c(
  "Sub-Saharan Africa", 
  "Asia and the Pacific", 
  "Latin America and the Caribbean", 
  "Rest of world"
)

stacked_data <- data.frame(
  year = rep(c(2008, 2012, 2016, 2020), 4),
  percent = c(65, 55, 67, 85, 130, 85, 65, 50, 10, 10, 10, 8, 60, 20, 10, 16),
  region = factor(rep(regions, each = 4), levels = rev(regions))
)

stacked_labels <- data.frame(
  labels = c(
    "Sub-Saharan Africa", 
    "Asia and the Pacific", 
    "Latin America and\nthe Caribbean",
    "Rest\nof world"
  ),
  x = c(2014, 2014, 2014, 2008.1),
  y = c(25, 100, 225, 225),
  color = c("white", "white", BROWN_DARKER, GREY_DARKER)
)


stacked_data <- read.csv(gzfile("data/001-stacked_data.gz"), check.names=FALSE)

# Aesthetics defined in the `ggplot()` call are reused in the 
# `geom_line()` and `geom_point()` calls.
plt1 <- ggplot(line_data, aes(year, percent)) +
  geom_line(aes(color = region), size = 2.4) +
  geom_point(
    aes(fill = region), 
    size = 5, 
    pch = 21, # Type of point that allows us to have both color (border) and fill.
    color = "white", 
    stroke = 1 # The width of the border, i.e. stroke.
  ) +
  # Set values for the color and the fill
  scale_color_manual(values = c(BLUE, GREEN, BROWN)) +
  scale_fill_manual(values = c(BLUE, GREEN, BROWN)) + 
  # Do not include any legend
  theme(legend.position = "none")

plt1

plt2 <- ggplot(stacked_data) +
  # color = "white" indicates the color of the lines between the areas
  geom_area(aes(year, percent, fill = region), color = "white") +
  scale_fill_manual(values = c(GREY, BROWN, GREEN, BLUE)) +
  theme(legend.position = "None") # no legend

plt2