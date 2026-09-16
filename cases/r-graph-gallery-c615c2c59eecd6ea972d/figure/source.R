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
    onclick = paste0(
      "this.style.fill = this.style.fill === \"red\" ? this.getAttribute(\"original-fill\") : \"red\";",
      "this.classList.toggle(\"highlighted\");",
      "var tooltip = document.getElementById(\"custom-tooltip\");",
      "tooltip.innerHTML = \"A chart by: R-Graph-Gallery.com\";",
      "tooltip.style.display = \"block\";",
      "tooltip.style.left = (event.pageX + 10) + \"px\";",
      "tooltip.style.top = (event.pageY + 10) + \"px\";",
      "setTimeout(function() { tooltip.style.display = \"none\"; }, 1500);",
      "confetti({
        particleCount: 1000,
        spread: 70,
        origin: { y: 0.6 }
      });"
    )
  ) +
  scale_size(range = c(.1, 24), name = "Population (M)") +
  scale_fill_viridis(discrete = TRUE, guide = FALSE, option = "A") +
  theme_ipsum() +
  ylab("Life Expectancy") +
  xlab("Gdp per Capita") +
  labs(title = "Click on a bubble for amazing effects!") +
  theme(legend.position = "none")

interactive_plot <- girafe(ggobj = plot)

html_content <- htmltools::tags$html(
  htmltools::tags$head(
    htmltools::tags$script(src = "https://cdn.jsdelivr.net/npm/canvas-confetti@1.5.1/dist/confetti.browser.min.js"),
    htmltools::tags$style("
      .highlighted {
        stroke: black;
        stroke-width: 10px;
      }
      #custom-tooltip {
        position: absolute;
        background: white;
        border: 1px solid black;
        padding: 5px;
        display: none;
        pointer-events: none;
      }
    ")
  ),
  htmltools::tags$body(
    interactive_plot,
    htmltools::tags$div(id = "custom-tooltip")
  )
)
htmltools::save_html(html_content, "HtmlWidget/geom-point-interactive-4.html")