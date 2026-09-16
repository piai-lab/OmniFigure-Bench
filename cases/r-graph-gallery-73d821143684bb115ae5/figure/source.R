# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE)

library(ggplot2)
library(gghighlight)

set.seed(123)
period <- 365
df <- data.frame(
  Date = seq(as.Date("2020-01-01"),
    by = "day",
    length.out = period
  ),
  Value = c(
    cumsum(rnorm(period)),
    cumsum(rnorm(period)),
    cumsum(rnorm(period))
  ),
  Type = c(
    rep("a", period),
    rep("b", period),
    rep("c", period)
  )
)

ggplot(df) +
  geom_line(aes(Date, Value, colour = Type)) +
  gghighlight(max(Value) > 15)

library(ggplot2)
library(gghighlight)

# dataset with 3 lines named "a", "b" and "c"
set.seed(1)
period <- 365
df <- data.frame(
  Date = seq(as.Date("2020-01-01"),
    by = "day",
    length.out = period
  ),
  Value = c(
    cumsum(rnorm(period)),
    cumsum(rnorm(period)),
    cumsum(rnorm(period))
  ),
  Type = c(
    rep("a", period),
    rep("b", period),
    rep("c", period)
  )
)

ggplot(df) +
  geom_line(aes(Date, Value, colour = Type)) +
  gghighlight(min(Value) < -15) # highlight the group if its min value is below -15

library(ggplot2)
library(gghighlight)

# load the iris dataset
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)

# show distribution of Sepal.Length of each species
ggplot(iris, aes(Sepal.Length, fill = Species)) +
  geom_histogram() +
  gghighlight() +
  facet_wrap(~Species)

library(ggplot2)
library(gghighlight)

# create dataset
set.seed(1)
df_scatter <- data.frame(
  xvalue = rnorm(n = 100),
  yvalue = rnorm(n = 100)
)

# show distribution of Sepal.Length of each species
ggplot(df_scatter, aes(xvalue, yvalue)) +
  geom_point() +
  gghighlight(yvalue > 1.5, xvalue < 1)

library(ggplot2)
library(gghighlight)

ggplot(df) +
  geom_line(aes(Date, Value, colour = Type)) +
  gghighlight(min(Value) < -15,
    unhighlighted_params = list(
      linewidth = 0.3,
      colour = alpha("lightblue", 0.8)
    )
  )