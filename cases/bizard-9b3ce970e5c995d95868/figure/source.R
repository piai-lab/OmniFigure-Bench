# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

data <- readr::read_csv(
"data/001-data.csv.gz")
head(data)

#| message: false

covid_all <- readr::read_csv(
"data/002-covid_all.csv.gz")
covid_China <- readr::read_csv(
"data/003-covid_China.csv.gz")
head(covid_all)
head(covid_China)

#| label: fig1gapminder
#| fig-cap: "Bubble chart (using plotly)"
#| out.width: "95%"
#| warning: false

plot1 <- gapminder %>%
  filter(year==1977) %>%
  ggplot(aes(gdpPercap, lifeExp, size = pop, color=continent))+
  geom_point() +
  theme_bw()
ggplotly(plot1)