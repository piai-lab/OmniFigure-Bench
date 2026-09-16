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

#| label: fig-ChangeSize
#| fig-cap: "Change the range of bubble size"
#| out.width: "95%"
#| warning: false

# Taking TCGA data as an example
p <- TCGA_clinic %>%
  arrange(desc(Age)) %>%
  ggplot(aes(x=T, y=OS.time, size = Age,color=Age)) +
  geom_point(alpha=0.4) +
  scale_size(range = c(.1, 12), name="Age")

p