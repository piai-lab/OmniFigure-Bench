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
                    fill = "#00000000",
                    pattern_fill  = "#00000000",
                    pattern_fill2 = "magenta") + 
  geom_line(data = df, colour = "black", linewidth = 0.8) +
  geom_point(shape = 16, size = 4.5, colour = "purple") +
  geom_point(shape = 16, size = 2.5, colour = "white") +
  ggtitle("Area chart with a color gradient and line with data points") + 
  theme_bw() +
  theme(plot.title = element_text(size = 14),
        panel.border       = element_blank(),
        axis.line.x        = element_line(),
        text               = element_text(size = 12),
        axis.ticks         = element_blank(),
        axis.text.y        = element_text(margin = margin(0,15,0,0, unit = "pt"))) +
  scale_alpha_identity() + labs(x="",y="")