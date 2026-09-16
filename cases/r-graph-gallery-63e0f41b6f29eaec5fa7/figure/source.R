# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# Data: numeric variables of the native mtcars dataset
data <- mtcars[ , c(1,3:6)]
 
# Plot

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)

plot(data , pch=20 , cex=1.5 , col="#69b3a2")