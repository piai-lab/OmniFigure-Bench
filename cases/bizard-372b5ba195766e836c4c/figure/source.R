# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# 1.Load iris data
data <- iris

# 2.Load gene expression data (first two rows)
data_counts <- read.csv("data/001-GSE243555_all_genes_with_counts.txt.gz", sep = "\t", header = TRUE, nrows = 10) 

axis_names <- data_counts[c(1, 2), 1]        # Save names
data_counts <- data_counts %>%      
  select(-1) %>%               # Remove first column
  slice(1:2) %>%               # remain the first two rows
  t()  %>%                     # Transpose
  as.data.frame() %>%
  setNames(c("V1", "V2"))      # Set column names

head(data_counts)

#| label: fig-ChangeLegendPosition
#| fig-cap: "Change Legend Position"
#| out.width: "95%"
#| warning: false

## Map categorical variables to other features
p_multi <- ggplot(data, aes(
  x = Sepal.Width, y = Sepal.Length,
  color = Species, shape = Species
)) +
  geom_point() +
  # use `theme()` to change the legend position
  theme(legend.position = "inside", legend.position.inside = c(0.87, 0.8))

p_multi

#| label: fig-RegressionEquation_Label
#| fig-cap: "Adjust the Position of the Regression Equation Label"
#| out.width: "95%"
#| warning: false

## Adjust the label to a suitable position
p <- ggplot(data_counts, aes(x = V1, y = V2)) +
  geom_point() +
  geom_smooth(method = "lm", formula = y ~ x, se = T, color = "red") +
  stat_poly_eq(use_label("eq"),
    formula = y ~ x, size = 4, method = "lm",
    label.y = 0.45, label.x = 0.5, angle = -5
  )

p

#| label: fig-RegressionEquations
#| fig-cap: "Plotting Multi-class Data with Regression Equations"
#| out.width: "95%"
#| warning: false

# Multi-class plotting with regression equations
p_multi <- ggplot(data, aes(x = Sepal.Width, y = Sepal.Length, color = Species, shape = Species)) +
  geom_point(size = 1.5) +
  scale_colour_manual(values = c("setosa" = "purple", "versicolor" = "blue", "virginica" = "pink")) +
  theme(legend.position = "inside", legend.position.inside = c(0.87, 0.8)) +      # Set the legend position
  geom_smooth(method = "lm", formula = y ~ x, se = T) +
  stat_poly_eq(use_label("eq"),
    formula = y ~ x, size = 3.5, method = "lm",
    label.x = c(0.6, 0.6, 0.6), label.y = c(0.2, 0.6, 0.75), angle = 10, color = "black"
  )

p_multi

#| label: fig-CorrelationCoefficient
#| fig-cap: "Display Correlation Coefficient"
#| out.width: "95%"
#| warning: false

# Display correlation coefficient
p <- ggplot(data_counts, aes(x = V1, y = V2)) +
  geom_point() +
  geom_smooth(method = "lm", formula = y ~ x, se = T, color = "red") +
  stat_cor(
    method = "pearson", label.sep = ",",
    p.accuracy = 0.00001, r.digits = 5, size = 4
  )

p