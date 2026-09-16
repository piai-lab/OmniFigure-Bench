# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE, 
  message=FALSE
)

library(tidyverse)
library(ggrepel)

lemurs <- readr::read_csv(
  "data/001-lemur_data.csv.gz"
)

taxonomy <- readr::read_csv(
  "data/002-taxonomy.csv.gz"
)

lem_longev <- lemurs %>% 
  # Keep unique combinations of the following variables.
  distinct(dlc_id, taxon, sex, age_max_live_or_dead_y) %>% 
  # Drop observations with Not Determined sex
  filter(sex != "ND") %>% 
  # Compute highest age and the number of lemurs for each specie and sex
  group_by(taxon, sex) %>% 
  summarise(longev = max(age_max_live_or_dead_y, na.rm = TRUE), n = n()) %>% 
  ungroup() %>% 
  # Pivot the data so we have two columns for each 'age_max' and 'count',
  # one if for Females and the other is for Males
  pivot_wider(id_cols = taxon, names_from = sex, values_from = c(longev, n)) %>% 
  # Create a column with the colors.
  # When female live longer, use blue. Otherwise, use orange.
  group_by(taxon) %>% 
  mutate(
    color = if_else(longev_F > longev_M, "#3A8AD8", "#F2A039"),
    taxon_id = cur_group_id()
    ) %>% 
  ungroup() %>% 
  # Clean one of the taxon names that is misspelled
  mutate(taxon = if_else(taxon == "CMED", "CMEAD", taxon)) %>% 
  # Merge aggregated data with the taxonomy to obtain species names
  left_join(taxonomy)

family1 = "Fira Sans Compressed"
family2 = "Faune"

plt <- ggplot(lem_longev) + 
  # Add horizontal lines in the bacground representing the years axis
  annotate(
    "segment", x = 1.1, xend = 1.9, 
    y = seq(10, 40, by = 1), yend = seq(10, 40, by = 1), 
    alpha = 0.2, size = 0.2
  ) +
  # Add points with the same color than the background. These are the 
  # background of the text indicating the ages
  annotate(
    "point", x = 1.5, y = seq(10, 40, by = 5), 
    size = 16, color = "grey96"
  ) +
  # Add the ages
  annotate(
    "text", x = 1.5, y = seq(10, 40, by = 5), 
    label = seq(10, 40, by = 5), size = 8, alpha = 0.2, 
    family = family2, fontface = "bold", color = "darkgreen"
  ) +
  # Add annotation indicating which sex is on each side
  annotate(
    "text", x = c(0.9, 2.1), y = 11.25, 
    label = c("Female", "Male"), hjust = c(1, 0), family = family2, 
    fontface = "bold", size = 10, alpha = 0.3, color = "darkgreen"
  ) +
  # Same lollipops as above
  geom_segment(aes(y = longev_F, yend = longev_M, x = 1, xend = 2, color = color)) +
  geom_point(aes(y = longev_F, x = 1, color = color, size = n_F)) +
  geom_point(aes(y = longev_M, x = 2, color = color, size = n_M)) +
  
  # Same labels as above
  geom_text_repel(
    data = subset(lem_longev, taxon_id %% 2 != 0),
    aes(y = longev_M, x = 2, label = latin_name),
    nudge_x = 0.1, hjust = 0, direction = "y", family = family1,
    point.padding = 1, segment.size = 0.2, color = "grey15"
  ) +
  geom_text_repel(
    data = subset(lem_longev, taxon_id %% 2 == 0),
    aes(y = longev_F, x = 1, label = latin_name),
    nudge_x = -0.1, hjust = 1, direction = "y", family = family1,
    point.padding = 1, segment.size = 0.2, color = "grey15"
  ) +
  scale_x_continuous(limits = c(0.5, 2.5)) +
  scale_color_identity() +
  # This scale determine how the legend for the size is created
  scale_size_continuous(
    range = c(0.5, 5), 
    breaks = seq(0, 120, by = 20), 
    name = "Total number of lemurs hosted at DLC by species and sex"
  ) +
  # Use a completely empty theme
  theme_void() +
  # Build a theme from scratch
  theme(
    # Set background color to grey96
    plot.background = element_rect(fill = "grey96", color = NA),
    # Send legend to bottom
    legend.position = "bottom",
    # Customize text of individual elements in the legend
    legend.text = element_text(family = family1, color = "darkgreen"),
    # Customize text of the legend title
    legend.title = element_text(family = family1, color = "darkgreen"),
    # Customize margin, the 10 is added to the top of the legend.
    legend.margin = margin(10, 0, 0, 0)
  )
  
plt