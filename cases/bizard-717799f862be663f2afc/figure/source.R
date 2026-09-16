# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# 1.Load iris data
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)
data <- iris

# 2. Load and filter time series data
# To simplify the plotting process, only the data from December is selected to represent the entire year
data_economics <- economics %>%
  select(date, psavert, uempmed) %>%
  filter(str_detect(date, "-12-01")) %>%
  slice_head(n = 25) %>%
  mutate(date = str_extract(date, "^\\d{4}")) %>% #extracts the 4-digit year from the beginning of each date string.
  select(date, psavert, uempmed)

# 3.Load gene expression data (first two rows)
data_counts <- read.csv("data/002-GSE243555_all_genes_with_counts.txt.gz", sep = "\t", header = TRUE, nrows = 10)

axis_names <- data_counts[c(1, 2), 1]        # Save names

data_counts <- data_counts %>%      
  select(-1) %>%               # Remove first column
  slice(1:2) %>%               # remain the first two rows
  t()  %>%                     # Transpose
  as.data.frame() %>%
  setNames(c("V1", "V2"))      # Set column names

head(data_counts)

#| label: fig-BasicHist
#| fig-cap: "Basic Plotting"
#| out.width: "95%"
#| warning: false

# Basic plotting, only adding `geom_line`
p <- ggplot(data[data$Species == "setosa", ], aes(x = Sepal.Width, y = Sepal.Length)) +
  geom_point(shape = 17, size = 1.5, color = "blue") +
  geom_line()

p

#| label: fig-LineStyle
#| fig-cap: "Set Line Styles"
#| out.width: "95%"
#| warning: false

## Set line styles
p <- ggplot(data[data$Species == "setosa", ], aes(x = Sepal.Width, y = Sepal.Length)) +
  geom_point(shape = 17, size = 1.5, color = "blue") +
  geom_line(orientation = "x", linetype = 1, color = "red", linewidth = 0.1)

p

#| label: fig-Multi-classData_plot
#| fig-cap: "Multiclass Data Plotting"
#| out.width: "95%"
#| warning: false

## Multiclass Data Plotting
## Use `color=Species`,`shape=Species`,`linetype=Species` to map categorical variables to multiple features
p <- ggplot(
  data[data$Species == "setosa" | data$Species == "virginica", ],
  aes(x = Sepal.Width, y = Sepal.Length)
) +
  geom_point(aes(color = Species, shape = Species), size = 1.5) +
  geom_line(aes(linetype = Species)) +
  # Change the position of the legend
  theme(legend.position = "inside", legend.position.inside = c(0.85, 0.8))

p

#| label: fig-GeneticData_plot
#| fig-cap: "Plotting with Genetic Data"
#| out.width: "95%"
#| warning: false

# Plotting with genetic data
p <- ggplot(data_counts, aes(x = V1, y = V2)) +
  geom_point(shape = 17, size = 1.5, color = "blue") +
  geom_line(orientation = "x", linetype = 1, color = "red", linewidth = 0.1) +
  theme(axis.text.x = element_text(angle = 90)) + # Avoid text overlap
  labs(x = axis_names[1], y = axis_names[2]) # Add x-axis and y-axis labels

p

#| label: fig-ComparisonDiagram
#| fig-cap: "Comparison Diagram"
#| out.width: "95%"
#| warning: false

p <- ggplot(data_economics, aes(x = psavert, y = uempmed)) +
  geom_point(shape = 17, size = 1.5, color = "blue") +
  geom_text(
    label = data_economics$date, nudge_x = 0,
    nudge_y = -0.1, size = 3
  ) +
  geom_line(linewidth = 1)

p

#| label: fig-ChronologicalOrder_plot
#| fig-cap: "Connect Points in Chronological Order"
#| out.width: "95%"
#| warning: false

# Sort by date
data_economics <- data_economics[order(data_economics$date), ]

# Use `geom_segment()` to draw line segments
p <- ggplot(data_economics, aes(x = psavert, y = uempmed)) +
  geom_point(shape = 17, size = 1.5, color = "blue") +
  geom_text(
    label = data_economics$date, nudge_x = 0,
    nudge_y = -0.1, size = 5
  ) +
  geom_segment(
    aes(
      xend = c(tail(psavert, n = 24), NA),
      yend = c(tail(uempmed, n = 24), NA)
    ),
    linewidth = 1
  )

p

#| label: fig-DrawArrows
#| fig-cap: "Draw Arrows"
#| out.width: "95%"
#| warning: false

# Sort by date
data_economics <- data_economics[order(data_economics$date), ]

# Use `geom_segment()` to draw line segments
p <- ggplot(data_economics, aes(x = psavert, y = uempmed)) +
  geom_point(shape = 17, size = 1.5, color = "blue") +
  geom_text(
    label = data_economics$date, nudge_x = 0,
    nudge_y = -0.1, size = 5
  ) +
  geom_segment(
    aes(
      xend = c(tail(psavert, n = 24), NA),
      yend = c(tail(uempmed, n = 24), NA)
    ),
    linewidth = 1, arrow = arrow(length = unit(0.5, "cm"))
  )

p