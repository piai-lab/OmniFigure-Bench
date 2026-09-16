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

#| label: fig-BasicRidgeline2
#| fig-cap: "Basic Ridgeline Plot Using the `Lung Cancer (Raponi 2006)` Dataset"
#| out.width: "95%"
#| warning: false

# Basic Ridgeline plot
p1_2 <- ggplot(TCGA_clinic, aes(x = OS.time, y = T, fill = T)) +
  geom_density_ridges(alpha = 0.5, scale = 2) +
  theme_ridges(font_size = 16, grid = TRUE) +
  theme(legend.position = "right")

p1_2

#| label: fig-ChangingShapes
#| fig-cap: "Histogram Ridgeline Plots Using the `iris` Dataset"
#| out.width: "95%"
#| warning: false

p2_1 <- ggplot(iris, aes(x = Sepal.Length, y = Species, fill = Species)) +
  geom_density_ridges(alpha = 0.5, stat = "binline", bins = 10) +
  theme_ridges(font_size = 16, grid = TRUE) +
  theme(legend.position = "none")

p2_1


#| label: fig-ChangingShapes2
#| fig-cap: "Histogram Ridgeline Plots Using the `Lung Cancer (Raponi 2006)` Dataset"
#| out.width: "95%"
#| warning: false

p2_2 <- ggplot(TCGA_clinic, aes(x = OS.time, y = T, fill = T)) +
  geom_density_ridges(alpha = 0.5, stat = "binline", bins = 10) +
  theme_ridges(font_size = 16, grid = TRUE) +
  theme(legend.position = "none")

p2_2

#| label: fig-ChangingColors
#| fig-cap: "Ridgeline Plot with Variable Colors Using the `iris` Dataset"
#| out.width: "95%"
#| warning: false

p3_1 <- ggplot(iris, aes(x = Sepal.Length, y = Species, fill = ..x..)) +  # Create ridge plot
  geom_density_ridges_gradient(scale = 3, rel_min_height = 0.01) +  # Adjust parameters
  scale_fill_viridis(name = "Sepal.Length", option = "C") +  # Adjust color mapping
  labs(title = 'Sepal.Length in iris') + 
  theme_ipsum() +   # Set image theme
  theme(legend.position = "bottom",  
        panel.spacing = unit(0.1, "lines"),
        strip.text.x = element_text(size = 8))

p3_1


#| label: fig-ChangingColors2
#| fig-cap: "Ridgeline Plot with Variable Colors Using the `Lung Cancer (Raponi 2006)` Dataset"
#| out.width: "95%"
#| warning: false

p3_2 <- ggplot(TCGA_clinic, aes(x = OS.time, y = T, fill = ..x..)) +  # Create ridge plot
  geom_density_ridges_gradient(scale = 1, rel_min_height = 0.01) +  # Adjust parameters
  scale_fill_viridis(name = "OS.time", option = "C") +  # Adjust color mapping
  labs(title = 'Distribution of OS.time in different tumor staging') + 
  theme_ipsum() +   # Set image theme
  theme(legend.position = "bottom", panel.spacing = unit(0.1, "lines"),
        strip.text.x = element_text(size = 8))

p3_2