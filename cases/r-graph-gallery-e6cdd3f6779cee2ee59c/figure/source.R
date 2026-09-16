# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE,
  message=FALSE
)

library(ggpattern)
library(ggplot2)
library(hrbrthemes)

df = data.frame(
  name=c("north","south","south-east","north-west","south-west"),
  val=sample(seq(7,15), 5)
)


df <- read.csv(gzfile("data/001-df.gz"), check.names=FALSE)

ggplot(df, aes(x=name, y=val)) +
 geom_col_pattern(
    aes(pattern=name,
        pattern_angle=name,
        pattern_spacing=name
        ), 
    fill            = 'white',
    colour          = 'black', 
    pattern_density = 0.5, 
    pattern_fill    = 'black',
    pattern_colour  = 'darkgrey'
  ) +
  theme_bw()