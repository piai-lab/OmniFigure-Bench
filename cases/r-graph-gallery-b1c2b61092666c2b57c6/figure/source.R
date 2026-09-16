# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE, 
  message=FALSE
)

library(rnaturalearth)
library(sf)
library(tidyverse)
library(cartogram)
library(ggforce)

world <- ne_countries(scale = 110, type = "countries", returnclass = "sf")%>%
  # Convert WGS84 to projected crs (here Robinson)
  sf::st_transform(world_ne, crs="ESRI:54030")

data <- read_csv('data/001-FAOSTAT_land_use_2020.csv.gz')

clean <- data%>%
  select(iso_a3='Area Code (ISO3)',item=Item,surface=Value)%>%
  # Simplify variable names
  mutate(item=case_when(
    item=="Agricultural land"~"total",
    item=="Arable land"~"crop",
    item=="Permanent meadows and pastures"~"grass"
  ))%>%
  # Pivot from long to wide
  pivot_wider(names_from=item,values_from=surface)

# Join data to world map
map <- world%>%
  left_join(clean)%>%
  drop_na(total)


ggplot(map, aes(fill=total))+
  geom_sf()