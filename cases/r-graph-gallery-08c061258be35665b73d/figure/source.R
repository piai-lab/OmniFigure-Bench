# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

library(ggplot2)
library(ggpattern)
library(hrbrthemes)

set.seed(0)
n = 10
x = 1:n
y = x + rnorm(n=n, mean=100, sd=20)
df = data.frame(xValue = x,
                yValue = y)


df <- read.csv(gzfile("data/001-df.gz"), check.names=FALSE)

ggplot(df, aes(xValue, yValue)) + 
  geom_area_pattern(data = df,
                    pattern = "gradient",
                    fill = "#00000010",
                    pattern_fill  = "#00000010",
                    pattern_fill2 = "blue")