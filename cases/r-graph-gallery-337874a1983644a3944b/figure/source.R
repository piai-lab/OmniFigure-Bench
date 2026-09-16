# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE,
  message=FALSE,
  fig.align='center',
  fig.width=6,
  fig.height=4
)

library(tidyverse)
library(ggbump)

year <- rep(2019:2021, 4)
revenue <- c(
  100, 200, 300,
  150, 250, 100,
  200, 300, 400,
  300, 200, 100
)

company <- c(
  "Company A", "Company A", "Company A",
  "Company B", "Company B", "Company B",
  "Company C", "Company C", "Company C",
  "Company D", "Company D", "Company D"
)

df <- data.frame(
  year = year,
  revenue = revenue,
  company = company
)


df <- read.csv(gzfile("data/001-df.gz"), check.names=FALSE)

ggplot(df, aes(x = year, y = revenue, color = company)) +
  geom_bump() +
  theme_minimal() +
  labs(
    title = "Revenue by Company",
    subtitle = "2019-2021"
  )

year <- rep(2019:2021, 3)
revenue <- c(
  100, 200, 300,
  150, 250, 100,
  200, 300, 400
)
company <- c(
  "Company A", "Company A", "Company A",
  "Company B", "Company B", "Company B",
  "Company C", "Company C", "Company C"
)
df <- data.frame(
  year = year,
  revenue = revenue,
  company = company
)

ggplot(df, aes(x = year, y = revenue, color = company)) +
  geom_bump(size=1.5) +
  geom_point(size=4) +
  scale_color_brewer(palette = "Accent") +
  theme_minimal()