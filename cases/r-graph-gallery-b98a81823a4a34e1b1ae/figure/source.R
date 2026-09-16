# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE,
  message=FALSE,
  fig.align='center',
  fig.width=8,
  fig.height=6
)

# Library
library(tidyverse)
library(countrycode)
library(rdbnomics)
library(ggbump)
library(MetBrewer)
library(scales)

allcty <- codelist |> filter(!is.na(eu28)) |> pull(iso3c) |> tolower()

gfcf_private <- rdb(provider_code = "AMECO", dataset_code = "UIGP", 
             dimensions = list(geo = allcty, unit = "mrd-ecu-eur"))
gdp <- rdb(provider_code = "AMECO", dataset_code = "UVGD",
           dimensions = list(geo = allcty, unit = "mrd-ecu-eur"))

data <- bind_rows(gfcf_private, gdp) |> 
  mutate(variable = case_when(
    str_detect(dataset_name, "private") ~ "GFCF_p",
    TRUE ~ "GDP")) |> 
  select(geo, variable, period, value) |> 
  pivot_wider(names_from = variable, values_from = value) |> 
  mutate(share_p = GFCF_p/GDP*100, year = year(period), geo = toupper(geo))

ranked <- data |> 
  filter(year %in% c(2000, 2010, 2020)) |> 
  mutate(ranking = rank(desc(share_p), ties.method = "first"), .by = year) |> 
  mutate(ctry = countrycode(geo, "iso3c", "country.name.de"),
         ctry = ifelse(geo == "CZE", "Tschechien", ctry))

selected <- c("AUT", "DEU", "IRL", "FRA")

ranked |>

selected <- read.csv(gzfile("data/001-selected.gz"), check.names=FALSE)

  ggplot(aes(x = year, y = ranking, group = geo)) +
  geom_bump(linewidth = 0.6, color = "gray90", smooth = 6) +
  geom_bump(aes(color = geo), linewidth = 0.8, smooth = 6,
                    data = ~. |> filter(geo %in% selected))