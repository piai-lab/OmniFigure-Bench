# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE, 
  message=FALSE
)

library(tidyverse) 
library(sf)

map<-sf::read_sf('https://github.com/BjnNowak/lego_map/raw/main/data/france_sport.gpkg')


map <- read.csv(gzfile("data/001-map.gz"), check.names=FALSE)

ggplot(map, aes(fill=value))+
  geom_sf()