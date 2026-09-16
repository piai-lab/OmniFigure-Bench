# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# 1.economics dataset
data <- economics[1:60, c(1, 4)]

head(data)

data_double <- economics[1:60, c(1, 4, 5)]   # This data is used for subplot merging and dual y-axis.

head(data_double)

# 2.Quantitative dehydration estimation data
data_water <- read.csv("data/001-dehydration_estimation.csv.gz", header = T)

axis_name <- colnames(data_water)[c(5, 8)]        # Record column names
data_water <- data_water %>%                      # Select 2 sets of data
  slice(c(19:27, 46:54)) %>%
  select(c(1, 5, 8)) %>%        
  setNames(c("V1", "V2", "V3")) %>%               # Change column name
  mutate(V4 = case_when(V1 == 3 ~ "people1",      # Column V4 serves as category labels.
                        V1 == 6 ~ "people2"))

head(data_water)

#| label: fig3multi
#| fig-cap: "Multi-class data plotting"
#| out.width: "95%"
#| warning: false

# Multi-class data plotting
p <- ggplot(data_water, aes(x = V2, y = V3, group = V4)) +     # V4 category labels are mapped to grouping and color features.
  geom_line(aes(color = V4)) +
  geom_point(aes(color = V4)) +
  ylab(axis_name[2]) +                      # Add axis labels
  xlab(axis_name[1]) +
  # Change the legend position
  theme(legend.position = "inside", legend.position.inside = c(0.85, 0.85))

p