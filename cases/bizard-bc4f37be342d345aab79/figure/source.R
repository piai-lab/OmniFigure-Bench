# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# R built-in data - iris
head(iris)

# TCGA database (using clinical data on lung cancer in 2020)
TCGA_clinic <- readr::read_tsv("data/001-raponi2006_public_raponi2006_public_clinicalMatrix.gz")
TCGA_clinic$T <- as.factor(TCGA_clinic$T)

# gapminder package
data <- gapminder %>% 
  filter(year=="2007") %>% 
  dplyr::select(-year)

#| label: fig-RefinedFig
#| fig-cap: "Refined Plot"
#| out.width: "95%"
#| warning: false

# Take the data in the gapminder package as an example
p <- data %>%
  arrange(desc(pop)) %>%
  mutate(country = factor(country, country)) %>%
  ggplot(aes(x=gdpPercap, y=lifeExp, size=pop, fill=continent)) +
  geom_point(alpha=0.5, shape=21, color="black") +
  scale_size(range = c(.1, 24), name="Population (M)") +
  scale_fill_viridis(discrete=TRUE, guide=FALSE, option="A") +
  theme_ipsum() +
  theme(legend.position="bottom") +
  ylab("Life Expectancy") +
  xlab("Gdp per Capita") +
  theme(legend.position = "none")

p