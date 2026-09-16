# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning = FALSE,
  message = FALSE
)

library(ggradar)
library(palmerpenguins)
library(tidyverse)
library(scales)
library(showtext)

font_add_google("Lobster Two", "lobstertwo")
font_add_google("Roboto", "roboto")

# Showtext will be automatically invoked when needed
showtext_auto()
penguins <- read.csv(gzfile("data/001-penguins.gz"), check.names=FALSE)
head(penguins, 3)

penguins_radar <- penguins %>%
  drop_na() %>%
  group_by(species) %>%
  summarise(
    avg_bill_length = mean(bill_length_mm),
    avg_bill_dept = mean(bill_depth_mm),
    avg_flipper_length = mean(flipper_length_mm),
    avg_body_mass = mean(body_mass_g)
  ) %>%
  ungroup() %>%
  mutate_at(vars(-species), rescale)

plt <- penguins_radar %>%
  ggradar(
    font.radar = "roboto",
    grid.label.size = 13, # Affects the grid annotations (0%, 50%, etc.)
    axis.label.size = 8.5, # Afftects the names of the variables
    group.point.size = 3 # Simply the size of the point
  )

ggsave(
  filename = here::here("img", "fromTheWeb", "web-radar-chart-with-R-preview1.png"),
  plot = plt,
  width = 5.7,
  height = 5,
  device = "png"
)

# 1. Set the position legend to bottom-right
# 2. Bottom-right justification
# 3. Customize text size and family
# 4. Remove background and border color for the keys
# 5. Remove legend background
plt <- plt +
  theme(
    legend.position = c(1, 0),
    legend.justification = c(1, 0),
    legend.text = element_text(size = 28, family = "roboto"),
    legend.key = element_rect(fill = NA, color = NA),
    legend.background = element_blank()
  )

ggsave(
  filename = here::here("img", "fromTheWeb", "web-radar-chart-with-R-preview2.png"),
  plot = plt,
  width = 5.7,
  height = 5,
  device = "png"
)