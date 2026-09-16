# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center")

library(ggplot2)
library(ggtext)


df <- read.csv(gzfile("data/001-df.gz"), check.names=FALSE)

ggplot(mtcars, aes(wt, mpg)) +
  geom_point() +
  labs(
    title = "Car <span style='color:blue;'>Weight</span> vs. <span style='color:red;'>MPG</span>",
    subtitle = "Relationship between <span style='color:blue;'>**weight**</span> and <span style='color:red;'>**miles per gallon**</span>"
  ) +
  theme(
    plot.title = element_markdown(),
    plot.subtitle = element_markdown()
  )

library(ggplot2)
library(ggtext)

ggplot(mtcars, aes(wt, mpg)) +
  geom_point() +
  labs(
    title = "Car Weight vs. MPG",
    subtitle = "Relationship between <span style='color:blue;'>weight</span> and <span style='color:red;'>miles per gallon</span>"
  ) +
  theme(plot.subtitle = element_markdown())

library(ggplot2)
library(ggtext)

ggplot(mtcars, aes(wt, mpg)) +
  geom_point() +
  labs(
    title = "Car Weight vs. MPG",
    subtitle = "**Bold text**, *italic text*, and <span style='color:#72874EFF;'>**colored text**</span>"
  ) +
  theme(plot.subtitle = element_markdown())

library(tidyverse)
library(ggtext)
library(glue)

data <- tibble(
  item_name = c("Item A", "Item B", "Item C", "Item D"),
  group = c("Group 1", "Group 2", "Group 3", "Group 4"),
  value = c(-1.5, 1.0, 2.5, 4.0)
)

data %>%
  mutate(
    color = c("#FF5733", "#33FF57", "#3357FF", "#FF33FF"),
    name = glue("<i style='color:{color}'>**{item_name}**</i> ({group})"),
    name = fct_reorder(name, value)
  ) %>%
  ggplot(aes(value, name, fill = color)) +
  geom_col(alpha = 0.5) +
  scale_fill_identity() +
  labs(caption = "Adapted example from the ***{ggtext}*** documentation<br>(using made-up data)") +
  theme(
    axis.text.y = element_markdown(),
    plot.caption = element_markdown(lineheight = 1.2)
  )

library(ggplot2)
library(tibble)
library(ggtext)

df <- tibble(
  label = c(
    "Another text **in bold.**",
    "Different linebreaks<br>Linebreaks<br><br>Double Linebreaks",
    "*y*<sup>3</sup> + 7*y* + *D*<sub>*j*</sub>",
    "More <span style='color:green'>green text **in bold.**</span><br>And *italicized text.*<br>
    And some <span style='font-size:16pt; color:purple'>large</span> text."
  ),
  x = c(.3, .2, .6, .8),
  y = c(.7, .3, .2, .4),
  hjust = c(0.5, 0, 1, 0.5),
  vjust = c(0.5, 1, 0.5, 0.5),
  angle = c(0, 10, 30, -30),
  color = c("black", "green", "black", "purple"),
  fill = c("ivory", "white", "lightgreen", "white")
)

ggplot(df) +
  aes(
    x, y,
    label = label, angle = angle, color = color, fill = fill,
    hjust = hjust, vjust = vjust
  ) +
  geom_richtext() +
  geom_point(color = "black", size = 1) +
  scale_color_identity() +
  scale_fill_identity() +
  xlim(0, 1) +
  ylim(0, 1)