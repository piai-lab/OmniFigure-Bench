# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center")

# library
library(ggplot2)
library(ggiraph)
library(tidyverse)
library(gapminder)
library(dplyr)
library(hrbrthemes)
library(viridis)

# The dataset is provided in the gapminder library
data <- gapminder %>%
  filter(year == "2007") %>%
  dplyr::select(-year) %>%
  arrange(desc(pop)) %>%
  mutate(country = factor(country, country))

plot <- data %>%

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)

  ggplot(mapping = aes(
    x = gdpPercap,
    y = lifeExp,
    size = pop,
    fill = continent,
    tooltip = paste("Country:", country, "<br>Life Expectancy:", lifeExp, "<br>GDP per capita:", gdpPercap),
    data_id = continent
  )) +
  geom_point_interactive(alpha = 0.5, shape = 21, color = "black") +
  scale_size(range = c(.1, 24), name = "Population (M)") +
  scale_fill_viridis(discrete = TRUE, guide = FALSE, option = "A") +
  theme_ipsum() +
  ylab("Life Expectancy") +
  xlab("Gdp per Capita") +
  theme(legend.position = "none")

interactive_plot <- girafe(ggobj = plot)
htmltools::save_html(interactive_plot, "HtmlWidget/geom-point-interactive-1.html")

plot <- data %>%
  ggplot(mapping = aes(
    x = gdpPercap,
    y = lifeExp,
    size = pop,
    fill = continent,
    tooltip = paste("Country:", country, "<br>Life Expectancy:", lifeExp, "<br>GDP/capita:", gdpPercap),
    data_id = continent
  )) +
  geom_point_interactive(
    alpha = 0.5,
    shape = 21,
    color = "black",
    onclick = "alert(\"Hello from R-Graph-Gallery.com\");"
  ) +
  scale_size(range = c(.1, 24), name = "Population (M)") +
  scale_fill_viridis(discrete = TRUE, guide = FALSE, option = "A") +
  theme_ipsum() +
  ylab("Life Expectancy") +
  xlab("Gdp per Capita") +
  labs(title = "Try to click on a bubble!") +
  theme(legend.position = "none")

interactive_plot <- girafe(ggobj = plot)
htmltools::save_html(interactive_plot, "HtmlWidget/geom-point-interactive-2.html")

plot <- data %>%
  ggplot(mapping = aes(
    x = gdpPercap,
    y = lifeExp,
    size = pop,
    fill = continent,
    tooltip = paste("Country:", country, "<br>Life Expectancy:", lifeExp, "<br>GDP/capita:", gdpPercap),
    data_id = continent
  )) +
  geom_point_interactive(
    alpha = 0.5,
    shape = 21,
    color = "black",
    onclick = "
      // Change point color
      d3.select(this).style(\"fill\", \"red\");

      // Increase point size
      d3.select(this).attr(\"r\", function() {
        return parseFloat(d3.select(this).attr(\"r\")) + 1.5;
      });
    "
  ) +
  scale_size(range = c(.1, 24), name = "Population (M)") +
  scale_fill_viridis(discrete = TRUE, guide = FALSE, option = "A") +
  theme_ipsum() +
  ylab("Life Expectancy") +
  xlab("Gdp per Capita") +
  labs(title = "Try to click on a bubble!") +
  theme(legend.position = "none")

interactive_plot <- girafe(ggobj = plot)
htmltools::save_html(interactive_plot, "HtmlWidget/geom-point-interactive-3.html")