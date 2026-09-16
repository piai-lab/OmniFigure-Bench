# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning = FALSE, 
  message = FALSE
)

knitr::opts_chunk$set(echo = TRUE)

library(tidyverse)
library(terra)     # For raster population file

pop_tib <- read.csv(gzfile("data/001-pop_tib.gz"), check.names=FALSE)

library(tidyterra) # To plot terra rasters with ggplot()
library(sf)        # For French department vector 
library(ggtext)    # To customize plot text

# France map
fr <- sf::read_sf('https://github.com/BjnNowak/bertin_tuto/raw/main/map/france_sport.gpkg')

# Population density in km2
pop <- terra::rast('https://github.com/BjnNowak/bertin_tuto/raw/main/map/france_pop_l93_2.tif')

# Rename raster band to "pop"
names(pop) <- "pop"


ggplot()+
  tidyterra::geom_spatraster(data=pop)

# Compute factor to reduce raster to 100 rows:
factor <- round(nrow(pop)/100)

# Aggregate to 100 rows
pop_agg <- terra::aggregate(
  pop, fact = factor,
  fun = "mean", na_rm=T
)

# Replace potential NAs by 0
pop_agg[is.na(pop_agg)] <- 0


# 1. Convert raster to tibble
pop_tib <- as_tibble(
  pop_agg,
  xy = TRUE,               # Get centroid of each cell 
  na.rm = TRUE
)

# 2. Convert tibble to point vector (sf object)
sf_pop <- pop_tib%>%
  st_as_sf(
    coords = c("x","y"), # Columns with longitude/latitude 
    crs= 2154            # Set CRS (here Lambert-93)
  )


# Keep only points inside metropolitan France
sf_pop_metro <- st_intersection(sf_pop, fr)

ggplot(sf_pop_metro)+
  geom_sf()


# Keep only points inside metropolitan France
sf_pop_metro <- sf_pop_metro%>%
  mutate(dens=case_when(
    pop<20~"A",
    pop<70~"B",
    pop<140~"C",
    pop<200~"D",
    TRUE~"E"
  ))



ggplot()+
  geom_sf(
    data=sf_pop_metro,
    mapping=aes(size=dens,geometry=geometry)
  )+
  scale_size_manual(
    values=c(0.5,1,1.5,2,2.5),
    label=c("<20 inhabitants","20 to 69","70 to 139","140 to 199","≥200 inhabitants")
  )

