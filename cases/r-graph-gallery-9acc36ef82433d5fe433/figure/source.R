# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE, 
  message=FALSE,
  fig.align='center'
)

library(tidyverse)
library(waffle)   
library(ggtext)
library(rnaturalearth)
library(sf)        

data <- read_csv('data/001-wheat_maize_2010_2020.csv.gz')     

clean<-data%>%
  dplyr::rename(M49 = 'Area Code (M49)')%>%
  drop_na(Value)%>%
  group_by(M49, Item)%>%
  summarize(yield=mean(Value)/10000)%>%
  ungroup()

wrld <- ne_countries(type = "countries", scale = "small", returnclass = "sf")%>%
  st_drop_geometry()

clean <- clean%>%
  left_join(wrld,by=c('M49'='un_a3'))%>%
  select(M49,Item,yield,continent)%>%
  drop_na(continent)

clean <- clean %>%
  mutate(
    rd=floor(yield),
    ct=1
  ) %>%
  group_by(rd, Item, continent)%>%
  summarize(
    n=sum(ct)
  ) %>%
  ungroup()

ggplot(
    # Keep only data for wheat
    clean%>%filter(Item=="Wheat"),
    aes(values=n, fill=continent)
  )+
  waffle::geom_waffle(
    n_rows = 4,        # Number of squares in each row
    color = "white",   # Border color
    flip = TRUE, na.rm=TRUE
  )+
  facet_grid(~rd)+
  coord_equal()

ggplot(
    clean%>%filter(rd<10),
    aes(values=n, fill=continent)
  )+
  waffle::geom_waffle(
    n_rows = 4,        # Number of squares in each row
    color = "white",   # Border color
    flip = TRUE, na.rm=TRUE
  )+
  # Add Item in facet_grid
  facet_grid(Item~rd)+
  coord_equal()