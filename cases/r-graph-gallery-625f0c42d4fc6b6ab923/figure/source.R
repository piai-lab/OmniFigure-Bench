# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# dataset with 3 lines named "a", "b" and "c"
set.seed(1)
period = 100
df = data.frame(Date = seq(as.Date("2020-01-01"),
                           by = "day",
                           length.out = period), 
                Value = c(cumsum(rnorm(period)),
                          cumsum(rnorm(period)),
                          cumsum(rnorm(period))),
                Type = c(rep("a", period),
                         rep("b", period),
                         rep("c", period)))

# Install the packages if not already done
# install.packages("ggplot2")
# install.packages("gghighlight")

# Load the package
library(ggplot2)
library(gghighlight)


df <- read.csv(gzfile("data/001-df.gz"), check.names=FALSE)

ggplot(df) +
  geom_line(aes(Date, Value, colour = Type), linewidth=1) +
  gghighlight(max(Value) > 10,
              unhighlighted_params = list(linewidth = 0.3,
                                          colour = alpha("blue", 0.7),
                                          linetype = "dashed"))

library(hrbrthemes)
library(patchwork)

plot1 = ggplot(df) +
  geom_line(aes(Date, Value, colour = Type), linewidth=0.4, color='#4393C3') +
  gghighlight(max(Value) > 10,
              unhighlighted_params = list(linewidth = 0.3,
                                          colour = alpha("darkred", 0.7),
                                          linetype = "dotted"),
              use_direct_label = FALSE) +
  theme_bw() + xlab("") + ylab("")

plot2 = ggplot(df) +
  geom_line(aes(Date, Value, colour = Type), linewidth=0.4, color='#4393C3') +
  gghighlight(min(Value) < -10,
              unhighlighted_params = list(linewidth = 0.3,
                                          colour = alpha("darkred", 0.7),
                                          linetype = "dotted"),
              use_direct_label = FALSE) +
  theme_bw() 

plot1 / plot2 + plot_annotation(title = 'This chart is built with gghighlight')