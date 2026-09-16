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

cpl<-clean%>%
  # Removing some countries with unrealistic yield for maize
  filter(rd<14)%>%
  # Complete all combinations for real continents, but with 0 value 
  # (this prevents cases from being created during the 2nd application of the function)
  complete(
    rd,Item,continent, 
    fill=list(n=0)
  )%>%
  # Add imaginary 'z' continent
  add_row(continent='z',Item='Wheat',n=0,rd=1)%>%
  # Complete all combination for the 'z' continente
  complete(
    rd,Item,continent, 
    fill=list(n=1)
  )

ggplot(
    cpl, # Use cpl (complete) tibble 
    aes(values=n, fill=continent)
  )+
  waffle::geom_waffle(
    n_rows = 4,              # Number of squares in each row
    color = "white",         # Border color
    flip = TRUE, na.rm=TRUE
  )+
  # Add Item in facet_grid
  facet_grid(Item~rd)+
  coord_equal()

pal_fill <- c(
  "Africa" = "#FFC43D", "Asia" = "#F0426B", "Europe" = "#5A4FCF",
  "South America" = "#06D6A0", "North America" = "#059E75",
  "Oceania" = "#F68EA6",
  # Set alpha to 0 to hide 'z'
  'z'=alpha('white',0)
)

pal_color <- c(
  "Africa" = "white", "Asia" = "white", "Europe" = "white",
  "South America" = "white", "North America" = "white",
  "Oceania" = "white",
  # Set alpha to 0 to hide 'z'
  'z'=alpha('white',0)
)

p1<-ggplot(
  cpl,
  aes(values=n,fill=continent,color=continent)
) +
  waffle::geom_waffle(
    n_rows = 3, 
    flip = TRUE, na.rm=TRUE
  ) +
  facet_grid(
    Item~rd, 
    switch="both"
  ) +
  scale_x_discrete()+
  scale_fill_manual(values=pal_fill)+
  scale_color_manual(values=pal_color)+
  coord_equal()

p1