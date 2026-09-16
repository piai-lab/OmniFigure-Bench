# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# libs
library(ggplot2)
library(ggpattern)

# Create data
data <- data.frame(
  name=c("A","B","C","D","E") ,  
  value=c(3, 12, 5, 18, 45)
  )

# Barplot

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)

ggplot(data, aes(x=name, y=value)) + 
  geom_col_pattern(
    aes(pattern_fill = name), 
    pattern = 'stripe',
    fill    = 'white',
    colour  = 'black'
  )

# libs
library(ggplot2)
library(ggpattern)

# Create data
data <- data.frame(
  name=c("A","B","C","D","E") ,  
  value=c(3, 12, 5, 18, 45)
  )

# Barplot
ggplot(data, aes(x=name, y=value)) + 
  geom_col_pattern(
    aes(pattern_fill = name), 
    pattern = 'stripe',
    fill    = 'white',
    colour  = 'black'
  )

# Bar chart using ggpattern with comments
ggplot(data, aes(x=name, y=value)) + # Usual ggplot2 call, "name" for the x axis, "value" for the y axis
  geom_col_pattern(
    aes(
      pattern_fill = name,
      fill= name,
      pattern = name,
    ),  
    colour  = 'black'
  )