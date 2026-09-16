# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE)

library(tidyverse)
library(sf)
library(classInt)
library(cartogram)
library(showtext)

# Loading fonts
font_add_google("DM Serif Display", "abril")
font_add_google("Tajawal", "tawa")
showtext_auto()

# Loading geojson of Barcelona's neighborhoods
barris <- st_read("https://raw.githubusercontent.com/lau-cloud/30DayChartChallenge2024/main/10_physical/0301040100_Barris_UNITATS_ADM.json",
  stringsAsFactors = FALSE,
  as_tibble = TRUE
)

# Loading geojson of Barcelona's boundary
perfil <- st_read("https://raw.githubusercontent.com/lau-cloud/30DayChartChallenge2024/main/10_physical/0301040100_TermeMunicipal_UNITATS_ADM.json",
  stringsAsFactors = FALSE,
  as_tibble = TRUE
)

pop_barris <- read.csv("data/001-10_physical.csv.gz")
names(barris)[29] <- "barri"
df <- barris |>
  left_join(pop_barris, by = "barri")

# Dividing number by 100 (each dot is 100 people)
df_100 <- df |>
  mutate(total_100 = total / 100)

# Applying Milos function
get_dot_density <- function() {
  num_dots <- ceiling(dplyr::select(as.data.frame(df_100), total_100))
  deu_dots <- map_df(
    names(num_dots),
    ~ sf::st_sample(df_100, size = num_dots[, .x], type = "random") |>
      sf::st_cast("POINT") |>
      sf::st_coordinates() |>
      as_tibble() |>
      setNames(c("long", "lat"))
  )
  return(deu_dots)
}

deu_dots <- get_dot_density()

ggplot(deu_dots) +
  geom_point(
    data = deu_dots, aes(x = long, y = lat),
    color = "#A0153E", size = .7, alpha = .3
  ) +
  geom_sf(
    data = barris, fill = "transparent",
    color = "white", linewidth = .6
  ) +
  labs(
    y = "",
    subtitle = "",
    x = "",
    title = "",
    caption = ""
  ) +
  theme_minimal() +
  geom_sf(data = perfil, fill = "transparent", color = "black", linewidth = 0.6) +
  theme(
    panel.grid = element_blank(),
    axis.text = element_blank(),
    plot.title = element_text(
      hjust = 0.5, family = "abril", size = 22,
      lineheight = 1.1,
      margin = margin(10, 0, 10, 0)
    ),
    plot.subtitle = element_text(
      hjust = 0.5,
      size = 12, color = "darkgrey"
    ),
    plot.caption = element_text(color = "grey", hjust = 0.7, size = 12)
  )
ggsave("img/graph/density-plot-2.png")