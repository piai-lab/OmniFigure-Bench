# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# Visualisation packages
library(ggplot2)
library(plotly)
library(viridis)
library(hrbrthemes)

# Data packages
library(gapminder)
library(dplyr) 

data <- gapminder %>% filter(year=="2007") %>% dplyr::select(-year)
data = data %>%  
  # Reorder countries to having big bubbles on top
  arrange(desc(pop)) %>%
  mutate(country = factor(country, country))

data = data %>% 
  mutate(text = paste(
    "Country: ", country,
    "\nPopulation (M): ", pop,
    "\nLife Expectancy: ", lifeExp,
    "\nGdp per capita: ", gdpPercap, sep="")
  )

p = data %>%

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)

  ggplot( aes(x=gdpPercap, y=lifeExp, size=pop, color=continent, text=text)) +
    geom_point(alpha=0.7) +
    scale_size(range = c(1.4, 19), name="Population (M)") +
    scale_color_viridis(discrete=TRUE, guide=FALSE) +
    theme_ipsum() +
    theme(legend.position="none")

# turn ggplot interactive with plotly
pp = ggplotly(p, tooltip="text")

# save the widget
#library(htmlwidgets)
#saveWidget(pp, file="HtmlWidget/plotlyDefaultTooltip2.html")

data <- data %>%
  mutate(text = paste(
    "<span style='font-size:16px;'><b>", country, "</b></span><br>",
    "<br><b>Population (M):</b> ", pop,
    "<br><b>Life Expectancy (years):</b> ", round(lifeExp, 2),
    "<br><b>Gdp per capita:</b> $", round(gdpPercap, 2),
    sep=""))

p <- data %>%
  ggplot(aes(x=gdpPercap, y=lifeExp, size=pop, color=continent, text=text)) +
    geom_point(alpha=0.7) +
    scale_size(range = c(1.4, 19), name="Population (M)") +
    scale_color_viridis(discrete=TRUE, guide=FALSE) +
    theme_ipsum() +
    theme(legend.position="none")

pp <- ggplotly(p, tooltip="text")
pp <- pp %>%
  layout(
    hoverlabel = list(bgcolor = "white",
                      font = list(size = 12, color = "black"))
  )

# save the widget
#library(htmlwidgets)
#saveWidget(pp, file="HtmlWidget/plotlyDefaultTooltip3.html")