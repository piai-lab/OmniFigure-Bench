# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning=FALSE,
  message=FALSE
)

library(tidyverse)
library(patchwork) #to combine plots

raw=tibble(
  labels=c(
    "Spirituality, faith and religion",
    "Freedom and independence",
    "Hobbies and recreation",
    "Physical and mental health",
    "COVID-19",
    "Pets",
    "Nature and the outdoors"),
  Dem=c(8,6,13,13,8,5,5),
  Rep=c(22,12,7,9,5,2,3)
)

df=raw

df_long=df %>%
  pivot_longer(-labels)

df_long %>%

df_long <- read.csv(gzfile("data/001-df_long.gz"), check.names=FALSE)

  ggplot(aes(x=value,y=labels)) +

  geom_line(aes(group=labels), color="#E7E7E7", linewidth=3.5) +
  # note that linewidth is a little larger than the point size
  # so that the line matches the height of the point. why is it
  # like that? i don't really know

  geom_point(aes(color=name), size=3) +
  theme_minimal() +
  theme(legend.position = "none",
        axis.text.y = element_text(color="black"),
        axis.text.x = element_text(color="#989898"),
        axis.title = element_blank(),
        panel.grid = element_blank()
        ) +
  scale_color_manual(values=c("#436685", "#BF2F24"))+
  scale_x_continuous(labels = scales::percent_format(scale = 1))
