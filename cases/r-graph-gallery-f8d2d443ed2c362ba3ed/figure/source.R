# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE, 
  message=FALSE,
  fig.align='center'
)

library(tidyverse)
library(patchwork)
library(camcorder)
library(showtext)
library(ggtext)
library(waffle)      

path = 'https://raw.githubusercontent.com/holtzy/R-graph-gallery/master/DATA/share-cereals.csv'
path = 'DATA/share-cereals.csv'
data <- read_csv(path)

# Set fonts
font_add_google("Staatliches","sta")
font_add_google("Raleway","ral")
showtext_auto()

# Plot size
gg_record(
  dir = file.path(tempdir(),"recording"), 
  device = "png", 
  height = 13.5, 
  width = 16, 
  units = "cm", 
  dpi = 300 
)


path <- read.csv(gzfile("data/001-path.gz"), check.names=FALSE)

ggplot(data, aes(fill = type, values = percent))+
  geom_waffle(na.rm=TRUE, n_rows=4, flip=F, size = 0.33, colour = "white")+
  facet_wrap(~reorder(lab, percent),ncol=1,strip.position = "left")+
  coord_equal()+
  guides(fill='none')+
  labs(
    title="<b>Share of cereals used as <span style='color:#f72585;'>animal feeds</span></b>",
    caption="<b>Data</b> OWID (year 2021) <b>| Plot</b> Benjamin Nowak"
  )+
  scale_fill_manual(values=c('#f72585','#4F0325'))+
  theme_void()+
  theme(
    plot.background = element_rect(fill="#222725",color=NA),
    plot.title = element_markdown(size=60,family='sta',margin=margin(0.5,0,0.5,-0.75,'cm'),color='white'),
    strip.text = element_markdown(hjust=0.5,size=30,family='ral',angle=90,margin=margin(0,0,0,0,'cm'),lineheight = 0.45,color='white'),
    plot.caption = element_markdown(size=25,family='ral',margin=margin(0.5,0,0.5,-0.75,'cm'),hjust=0,color='white'),
  )

# Save the plot
ggsave("img/graph/web-waffle-chart-share.png", width = 16, height = 13.5, units = "cm")