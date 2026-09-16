# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE, 
  message=FALSE,
  fig.align='center'
)

library(rio) # for importing data
library(data.table) # for data wrangling
library(forcats) # to recode to factor
library(ggplot2) # for data visualization
library(waffle) # to get the waffle geometrz
library(ggtext) # to add text annotations
library(patchwork) # to combine plots
library(showtext) # to get fonts

# import 
dat <- import("https://nyc3.digitaloceanspaces.com/owid-public/data/energy/owid-energy-data.csv")
setDT(dat)

# function to round down to the nearest decade
round_to_decade <- function(year) {
  return(year - year %% 10)
}

# sum consumption for france by source, every 10 years from 1900 to 2020
dat_sum <- dat[
    year >= 1960 & country == "France", 
    lapply(.SD, function(x) sum(x, na.rm = TRUE)), 
    .SDcols = c("biofuel_consumption", "coal_consumption", "gas_consumption", 
               "hydro_consumption", "nuclear_consumption", "oil_consumption", 
               "other_renewable_consumption", "solar_consumption", "wind_consumption"),
    by = .(country, decade = round_to_decade(year))
]

# pivot longer
dat_sum <- melt(dat_sum, id.vars = c("country", "decade"))
# consumption per year as perc of total
dat_sum[, perc := (value / sum(value)) * 100, by = .(country, decade)]
# remove NA
dat_sum <- na.omit(dat_sum, cols = "perc")
# ensure sum=100 for each decade
dat_sum <- dat_sum[, perc_int := as.integer(round(perc))][,
  perc_int := {
    current_sum <- sum(perc_int)
    if (current_sum != 100) {
      diff <- 100 - current_sum
      perc_int[which.max(value)] <- perc_int[which.max(value)] + diff
    }
    perc_int
  }, by = decade][
  perc_int > 0
]
# year to character with an s for decade
dat_sum[, decade_chr := paste0(as.character(decade), "s")] 

# legend of energy
energy_sources <- c(
  "Coal" = "coal_consumption",
  "Oil" = "oil_consumption",
  "Gas" = "gas_consumption",
  "Hydro" = "hydro_consumption",
  "Nuclear" = "nuclear_consumption",
  "Biofuel" = "biofuel_consumption",
  "Solar" = "solar_consumption",
  "Wind" = "wind_consumption",
  "Other Renewables" = "other_renewable_consumption"
)
energy_colors = c(
  "Coal" = "#444239FF",
  "Oil" = "#035F72FF",
  "Gas" = "#D77186FF",
  "Hydro" = "#A4B7E1FF",
  "Nuclear" = "#E69F00",
  "Biofuel" = "#B0986CFF",
  "Solar" = "#F8D564FF",
  "Wind" = "#56B4E9",
  "Other Renewables" = "#1BB6AFFF"
)

# add levels and order by energy_sources
dat_sum <- dat_sum[,
  variable := factor(
    fct_recode(variable, !!!energy_sources),
    levels = names(energy_sources)
  )
]
setorder(dat_sum, decade, variable)


energy_colors <- read.csv(gzfile("data/001-energy_colors.gz"), check.names=FALSE)

g <- ggplot(dat_sum, aes(fill = variable, values = perc_int)) +
    geom_waffle(
        color = "white", 
        size = 0.2, 
        n_rows = 5, 
        flip = TRUE,
        make_proportional = FALSE
    ) +
    # since 
    facet_wrap(
        ~decade_chr,
        nrow = 1, 
        strip.position = "bottom"
    ) +
    scale_x_discrete() + 
    scale_y_continuous(
        labels = function(x) x * 5,
        expand = c(0,0)) + 
    scale_fill_manual(
        values = energy_colors, 
        breaks = names(energy_sources), 
        name = "Energy Source", 
        drop = FALSE
    )
g