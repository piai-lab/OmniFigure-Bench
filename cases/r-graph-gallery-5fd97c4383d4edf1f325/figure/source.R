# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# library
library(ggplot2)

# The mtcars dataset is natively available in R
#head(mpg)
 
# Top Left: Set a unique color with fill, colour, and alpha

mtcars <- read.csv(gzfile("data/001-mtcars.gz"), check.names=FALSE)


mpg <- read.csv(gzfile("data/002-mpg.gz"), check.names=FALSE)

ggplot(mpg, aes(x=class, y=hwy)) + 
    geom_boxplot(color="red", fill="orange", alpha=0.2) +
    xlab("") + 
    theme(plot.margin=unit(c(2,2,2,2),"cm"))
 
# Top Right: Set a different color for each group with default color palette
ggplot(mpg, aes(x=class, y=hwy, fill=class)) + 
    geom_boxplot() +
    theme(legend.position="none") +
    xlab("") + 
    theme(plot.margin=unit(c(2,2,2,2),"cm"))

# Bottom Left: Use a palette from colorBrewer
ggplot(mpg, aes(x=class, y=hwy, fill=class)) + 
    geom_boxplot() +
    theme(legend.position="none") +
    scale_fill_brewer(palette="Set3") +
    xlab("") + 
    theme(plot.margin=unit(c(2,2,2,2),"cm"))
 
# Bottom Right
library(viridis)
ggplot(mpg, aes(x=class, y=hwy, fill=class)) + 
    geom_boxplot(alpha=0.9) +
    theme(legend.position="none") +
    scale_fill_viridis(discrete=TRUE) +
    xlab("") + 
    theme(plot.margin=unit(c(2,2,2,2),"cm"))

# library
library(ggplot2)
 
# The mtcars dataset is natively available in R
#head(mpg)
 
# Top Left: Set a unique color with fill, colour, and alpha
ggplot(mpg, aes(x=class, y=hwy)) + 
    geom_boxplot(color="red", fill="orange", alpha=0.2)
 
# Top Right: Set a different color for each group
ggplot(mpg, aes(x=class, y=hwy, fill=class)) + 
    geom_boxplot(alpha=0.3) +
    theme(legend.position="none")

# Bottom Left
ggplot(mpg, aes(x=class, y=hwy, fill=class)) + 
    geom_boxplot(alpha=0.3) +
    theme(legend.position="none") +
    scale_fill_brewer(palette="BuPu")
 
# Bottom Right
ggplot(mpg, aes(x=class, y=hwy, fill=class)) + 
    geom_boxplot(alpha=0.3) +
    theme(legend.position="none") +
    scale_fill_brewer(palette="Dark2")

# Libraries
library(ggplot2)
library(dplyr)
library(hrbrthemes)

# Work with the natively available mpg dataset
mpg %>% 
  
  # Add a column called 'type': do we want to highlight the group or not?
  mutate( type=ifelse(class=="subcompact","Highlighted","Normal")) %>%
  
  # Build the boxplot. In the 'fill' argument, give this column
  ggplot( aes(x=class, y=hwy, fill=type, alpha=type)) + 
    geom_boxplot() +
    scale_fill_manual(values=c("#69b3a2", "grey")) +
    scale_alpha_manual(values=c(1,0.1)) +
    theme_ipsum() +
    theme(legend.position = "none")  +
    xlab("")


# Libraries
library(ggplot2)
library(dplyr)
library(hrbrthemes)

# Work with the natively available mpg dataset
mpg %>% 
  
  # Add a column called 'type': do we want to highlight the group or not?
  mutate( type=ifelse(class=="subcompact","Highlighted","Normal")) %>%
  
  # Build the boxplot. In the 'fill' argument, give this column
  ggplot( aes(x=class, y=hwy, fill=type, alpha=type)) + 
    geom_boxplot() +
    scale_fill_manual(values=c("#69b3a2", "grey")) +
    scale_alpha_manual(values=c(1,0.1)) +
    theme_ipsum() +
    theme(legend.position = "none") +
    xlab("")