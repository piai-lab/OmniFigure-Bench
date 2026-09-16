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

plt <- ggplot(lem_longev) + 
  geom_segment(aes(y = longev_F, yend = longev_M, x = 1, xend = 2, color = color)) +
  geom_point(aes(y = longev_F, x = 1, color = color, size = n_F)) +
  geom_point(aes(y = longev_M, x = 2, color = color, size = n_M)) +
  scale_color_identity()

plt