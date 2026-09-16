# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load iris dataset
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)

# Load Lung Cancer (Raponi 2006) clinical data
TCGA_clinic <- readr::read_tsv("data/002-raponi2006_public-2Fraponi2006_public_clinicalMatrix.gz") %>%
  mutate(T = as.factor(T))
head(TCGA_clinic)

#| label: fig-BasicRidgeline
#| fig-cap: "Basic Ridgeline Plot Using the `iris` Dataset"
#| out.width: "95%"
#| warning: false

# Basic Ridgeline plot
p1_1 <- ggplot(iris, aes(x = Sepal.Length, y = Species, fill = Species)) +
  geom_density_ridges(alpha = 0.5) +
  theme_ridges(font_size = 16, grid = TRUE) +
  theme(legend.position = "right")

p1_1