# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, dpi = 300, dev = "ragg_png")

# Load libraries
library(dplyr) # data wrangling
library(cartogram) # for the cartogram
library(ggplot2) # to realize the plots
library(transformr) # needed in order to make gganimate works with sf
library(gganimate) # To realize the animation
library(sf) # read shapefiles

# Get the shape file of Africa, see how on
# https://r-graph-gallery.com/168-load-a-shape-file-into-r.html

# I stored the data on a DATA folder and read it from there
wrld_simpl <- read_sf("DATA/world_shape_file/TM_WORLD_BORDERS_SIMPL-0.3.shp")
afr <- wrld_simpl[wrld_simpl$REGION == 2, ]

# We can visualize the region's boundaries with the plot function

i <- read.csv(gzfile("data/001-i.gz"), check.names=FALSE)

plot(st_geometry(afr))

# need first to "change" the projection to Mercator (AKA Google Maps): EPSG: 3857
afr <- st_transform(afr, 3857)


# construct a cartogram using the population in 2005
afr_cartogram <- cartogram_cont(afr, "POP2005", itermax = 7)

# A basic representation
plot(st_geometry(afr_cartogram))

# Using the advice of chart #331 we can custom it to get a better result:

ggplot() +
  geom_sf(
    data = afr, aes(fill = POP2005 / 1000000),
    linewidth = 0, alpha = 0.9
  ) +
  theme_void() +
  scale_fill_viridis_c(
    name = "Population (M)", breaks = c(1, 50, 100, 140),
    guide = guide_legend(
      keyheight = unit(3, units = "mm"),
      keywidth = unit(12, units = "mm"),
      label.position = "bottom",
      title.position = "top", nrow = 1
    )
  ) +
  labs(title = "Africa", subtitle = "Population per country in 2005") +
  theme(
    text = element_text(color = "#22211d"),
    plot.background = element_rect(fill = "#f5f5f4", color = NA),
    panel.background = element_rect(fill = "#f5f5f4", color = NA),
    legend.background = element_rect(fill = "#f5f5f4", color = NA),
    plot.title = element_text(
      size = 22, hjust = 0.5, color = "#4e4d47",
      margin = margin(b = -0.1, t = 0.4, l = 2, unit = "cm")
    ),
    plot.subtitle = element_text(
      size = 13, hjust = 0.5, color = "#4e4d47",
      margin = margin(b = -0.1, t = 0.4, l = 2, unit = "cm")
    ),
    legend.position = c(0.2, 0.26)
  )

# You can do the same for afr_cartogram

# Loop to create states
afr$id <- seq(1, nrow(afr))
afr$.frame <- 0

# Store the loop on this object
dt1 <- afr
afr_cartogram <- afr

for (i in 1:15) {
  afr_cartogram <- cartogram_cont(afr_cartogram, "POP2005", itermax = 1)
  afr_cartogram$.frame <- i

  dt1 <- rbind(dt1, afr_cartogram)
}

# Arrange in the inverse order now to go back to the initial state
dt2 <- dt1 %>%
  arrange(desc(.frame), id) %>%
  mutate(.frame = -1 * .frame + 31)

dt <- bind_rows(dt1, dt2) %>% arrange(.frame, id)

# check a few frames
ggplot() +
  geom_sf(data = dt %>% filter(.frame == 0), aes(fill = POP2005), linewidth = 0)

ggplot() +
  geom_sf(
    data = dt %>% filter(.frame == 5), aes(fill = POP2005),
    linewidth = 0
  )

ggplot() +
  geom_sf(
    data = dt %>% filter(.frame == 15), aes(fill = POP2005),
    linewidth = 0
  )