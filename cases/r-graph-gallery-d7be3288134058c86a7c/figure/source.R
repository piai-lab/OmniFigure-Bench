# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning = FALSE, 
  message = FALSE
)

library(ggrepel)
library(palmerpenguins)
library(randomNames)
library(tidyverse)
penguins <- read.csv(gzfile("data/001-penguins.gz"), check.names=FALSE)

penguins <- drop_na(penguins)

## Generate random names
# The results of set.seed may depends on R version.
set.seed(2021+03+27)
name_vector <- randomNames(nrow(penguins), which.names = "first")

## Create 'highlight' indicator variable
penguins <- penguins %>% 
  mutate(
    name = name_vector,
    highlight = case_when(
      str_starts(name, "C") ~ name,
      TRUE ~ ""
      )
    ) 

# Note `color = species` and s`hape = species`.
# This means each species will have BOTH  a different color and shape.
plt <- ggplot(penguins, aes(x = flipper_length_mm, y = bill_length_mm)) +
  geom_point(
    aes(color = species, shape = species),
    size = 1.5, 
    alpha = 0.8 # It's nice to add some transparency because there may be overlap.
  ) +
  # Use custom colors
  scale_color_manual(
    values = c("#386cb0", "#fdb462", "#7fc97f")
  )

ggsave(
  filename = here::here("img", "fromTheWeb", "web-scatterplot-and-ggrepel-preview1.png"),
  width = 6,
  height = 6,
  plot = plt
)

plt <- plt + 
  geom_text_repel(
    aes(label = highlight),
    family = "Poppins",
    size = 3,
    min.segment.length = 0, 
    seed = 42, 
    box.padding = 0.5,
    max.overlaps = Inf,
    arrow = arrow(length = unit(0.010, "npc")),
    nudge_x = .15,
    nudge_y = .5,
    color = "grey50"
  )

ggsave(
  filename = here::here("img", "fromTheWeb", "web-scatterplot-and-ggrepel-preview2.png"),
  plot = plt,
  width = 6,
  height = 6,
  device = "png"
)