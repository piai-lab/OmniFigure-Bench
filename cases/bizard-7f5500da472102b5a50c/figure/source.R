# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Data reading and processing code can be displayed freely------
# Generate simulated clinical data
set.seed(123)
n <- 12  # Sample size

df <- data.frame(
  id = 1:n,
  patient = paste0("P-", sprintf("%02d", 1:n)),
  value = c(rnorm(6, 80, 15), rnorm(6, 120, 20)),  # Control group and treatment group
  group = rep(c("Control", "Treatment"), each = 6)
) %>%
  mutate(
    angle = 90 - 360 * (id - 0.5)/n,
    hjust = ifelse(angle < -90, 1, 0),
    angle = ifelse(angle < -90, angle + 180, angle)
  )

# Adding built-in datasets
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)

#| label: fig-1.1BasicRadial
#| fig-cap: "Radial plot of gene expression range"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 6

# Basic histogram
p1 <- ggplot(df, aes(x = factor(id), y = value)) +
  geom_col(aes(fill = group), width = 0.8, alpha = 0.8) +
  coord_radial(inner.radius = 0.3) +
  scale_fill_manual(values = c("#1E88E5", "#D81B60")) +
  theme_void() +
  labs(title = "Comparison of indicators between the treatment group and the control group")
p1

#| label: fig-1.2LabeledRadial
#| fig-cap: "Radial plot with patient labels"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 6

p2 <- ggplot(df, aes(x = factor(id))) +
  geom_col(aes(y = value, fill = group), width = 0.85) +
  geom_text(aes(y = value + 15, label = patient, angle = angle), 
            size = 3, hjust = 0.3) +
  coord_radial(start = -0.05 * pi) +
  scale_fill_manual(values = c("#004D40", "#FFA000")) +
  theme_void() +
  labs(fill = "Experimental groups")

p2

#| label: fig-2.1DensityCurve
#| fig-cap: "Scientific-grade radial histogram"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 6

p1 <- ggplot(df) +
  geom_col(aes(x = id, y = value, fill = group), width = 0.85) +
  geom_hline(yintercept = c(50, 100, 150), 
             color = "grey80", linetype = "dashed") +
  geom_segment(aes(x = 0.5, xend = n+0.5, y = 100, yend = 100),
               color = "#283593", linewidth = 0.8) +
  geom_text(aes(x = id, y = value + 20, label = patient, angle = angle),
            size = 3, hjust = 0.3) +
  coord_radial(inner.radius = 0.25) +
  scale_fill_brewer(palette = "Set2") +
  theme_void() +
  labs(caption = "The dotted line represents the reference interval of clinical indicators") +
  theme(legend.position = "bottom")

p1

#| label: fig-2.2DensityCurve
#| fig-cap: "Scientific-grade radial histogram"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 6

# Generate the main drawing object
p1 <-  ggplot(df) +
  geom_col(aes(x = id, y = value, fill = group), 
           width = 0.85, alpha = 0.8) +
  
  # ========== Core coordinate axis system ==========
# Main Y axis (along the 0 degree direction)
geom_segment(aes(x = 0.5, xend = 0.5, y = 0, yend = max(df$value) * 1.1),
             color = "grey40", linewidth = 0.6, 
             arrow = arrow(length = unit(0.2, "cm"))) +
  
  # Y-axis scale lines (radial)
  do.call(c, lapply(c(50, 100, 150), function(yval) {
    geom_segment(aes(x = 0.5 - 0.05, xend = 0.5 + 0.05,
                     y = yval, yend = yval),
                 color = "grey50", linewidth = 0.4)
  })) +  # Merge elements in a list
  
  # Y-axis tick labels (along the axis direction)
  do.call(c, lapply(c(50, 100, 150), function(yval) {
    geom_text(aes(x = 0.5 + 0.1, y = yval,
                  label = yval, angle = -90),
              color = "grey30", size = 3.5, hjust = 0)
  })) +  # Merge elements in a list
  
  # Other horizontal lines and data labels
  geom_hline(yintercept = c(50, 100, 150), 
             color = "grey80", linetype = "dashed") +
  geom_segment(aes(x = 0.5, xend = 0.5, y = 100, yend = 100), 
               color = "#283593", linewidth = 0.8) + # Modify the end coordinates to adapt to polar coordinates
  geom_text(aes(x = id, y = value + 20, label = patient, angle = angle),
            size = 3, hjust = 0.3) +
  
  # ========== Coordinate system settings ==========
coord_radial(inner.radius = 0.35,
             start = -0.1 * pi) +
  
  # ========== Visual Mapping ==========
scale_fill_viridis_d(option = "C", begin = 0.2) +
  theme_void() +
  labs(caption = "The dotted line represents the reference interval of clinical indicators") +
  theme(plot.margin = margin(2, 2, 2, 2, "cm"),
        legend.position = "bottom")

p1