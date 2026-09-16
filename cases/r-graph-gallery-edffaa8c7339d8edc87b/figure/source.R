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

library(tidyverse)
library(ggtext)
library(glue)

data <- tibble(
  item_name = c("Item A", "Item B", "Item C", "Item D"),
  group = c("Group 1", "Group 2", "Group 3", "Group 4"),
  value = c(-1.5, 1.0, 2.5, 4.0)
)

data %>%
  mutate(
    color = c("#FF5733", "#33FF57", "#3357FF", "#FF33FF"),
    name = glue("<i style='color:{color}'>**{item_name}**</i> ({group})"),
    name = fct_reorder(name, value)
  ) %>%
  ggplot(aes(value, name, fill = color)) +
  geom_col(alpha = 0.5) +
  scale_fill_identity() +
  labs(caption = "Adapted example from the ***{ggtext}*** documentation<br>(using made-up data)") +
  theme(
    axis.text.y = element_markdown(),
    plot.caption = element_markdown(lineheight = 1.2)
  )