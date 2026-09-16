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
  # Add base map with French departments
  geom_sf(
    fr,
    mapping=aes(geometry=geom),
    color="black",
    fill="white"
  )+
  geom_sf(
    sf_pop_metro,
    mapping=aes(geometry=geometry,size=dens),
    # Use a point with a border AND a fill
    pch=21,color="white",fill="black",stroke=0.05
  )+
  scale_size_manual(
    values=c(1,1.5,2,2.5,3),
    label=c("<20 inhabitants","20 to 69","70 to 139","140 to 199","≥200 inhabitants")
  )+
  # Customize labels
  labs(
    title="**Population density in France**",
    subtitle="in the way of Jacques Bertin",
    size="**Population density**<br><span style='color:grey'>Inhabitants per km<sup>2</sup></span>",
    caption="**Data** GHSL **| Plot** @BjnNowak"
  )+
  theme_void()+
  theme(
    plot.margin = margin(1,1,1,1,"cm"),
    plot.background = element_rect(fill="white",color=NA),
    legend.position = "right",
    legend.title = element_markdown(),
    legend.text = element_text(),
    plot.title = element_markdown(hjust=0.5),
    plot.subtitle = element_text(hjust=0.5,color="grey40"),
    plot.caption = element_markdown(color="grey20",hjust=0.5)
  )

