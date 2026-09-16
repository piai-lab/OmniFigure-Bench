# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
  warning = FALSE, message = FALSE, dev = "ragg_png", res = 500, retina = 1,
  fig.align = "center"
)

# Load packages
library(tidyverse)
library(fuzzyjoin)
library(ggstream)
library(colorspace)
library(ggtext)
library(cowplot)

df_char_vis <- readr::read_csv("data/001-character_visualization.csv.gz")

df_best_chars <- tibble(
  rank = 1:10,
  char_popular = c(
    "Wolverine", "Magneto",
    "Nightcrawler", "Gambit",
    "Storm", "Colossus",
    "Phoenix", "Professor X",
    "Iceman", "Rogue"
  )
)

df_best_stream <- df_char_vis %>%
  regex_inner_join(df_best_chars, by = c(character = "char_popular")) %>%
  group_by(character, char_popular, costume, rank, issue) %>%
  summarize_if(is.numeric, sum, na.rm = TRUE) %>%
  ungroup() %>%
  filter(rank <= 5) %>% # Keep top 5 characters
  filter(issue < 281)

df_smooth <- df_best_stream %>%
  group_by(character, char_popular, costume, rank) %>%
  slice(1:4) %>%
  mutate(
    issue = c(
      min(df_best_stream$issue) - 20,
      min(df_best_stream$issue) - 5,
      max(df_best_stream$issue) + 5,
      max(df_best_stream$issue) + 20
    ),
    speech = c(0, .001, .001, 0),
    thought = c(0, .001, .001, 0),
    narrative = c(0, .001, .001, 0),
    depicted = c(0, .001, .001, 0)
  )

## factor levels for type of appearance
levels <- c("depicted", "speech", "thought", "narrative")

## factorized data in long format
df_best_stream_fct <- df_best_stream %>%
  bind_rows(df_smooth) %>%
  mutate(
    costume = if_else(costume == "Costume", "costumed", "casual"),
    char_costume = if_else(
      char_popular == "Storm",
      glue::glue("{char_popular} ({costume})"),
      glue::glue("{char_popular} ({costume})   ")
    ),
    char_costume = fct_reorder(char_costume, rank)
  ) %>%
  pivot_longer(
    cols = speech:depicted,
    names_to = "parameter",
    values_to = "value"
  ) %>%
  mutate(parameter = factor(parameter, levels = levels))

# Define the color palette
pal <- c(
  "#FFB400", lighten("#FFB400", .25, space = "HLS"),
  "#C20008", lighten("#C20008", .2, space = "HLS"),
  "#13AFEF", lighten("#13AFEF", .25, space = "HLS"),
  "#8E038E", lighten("#8E038E", .2, space = "HLS"),
  "#595A52", lighten("#595A52", .15, space = "HLS")
)

# These are going to be labels added to each panel
labels <- tibble(
  issue = 78,
  value = c(-21, -19, -14, -11),
  parameter = factor(levels, levels = levels),
  label = c("Depicted", "Speech\nBubbles", "Thought\nBubbles", "Narrative\nStatements")
)

# These are going to be the text annotations
# If you wonder about the '**' or the '<sup>' within the text, let me tell you
# this is just Markdown syntax used by the ggtext library to make custom text
# annotations very easy!
texts <- tibble(
  issue = c(295, 80, 245, 127, 196),
  value = c(-35, 35, 30, 57, 55),
  parameter = c("depicted", "depicted", "thought", "speech", "speech"),
  text = c(
    '**Gambit** was introduced for the first time in issue #266 called "Gambit: Out of the Frying Pan"— nevertheless, he is the **4<sup>th</sup> most popular X-Men character**!',
    "**Wolverine is the most popular X-Men** and has a regular presence in the X-Men comics between 1975 and 1991.",
    "**Storm** is by far the most thoughtful of the five most popular X-Men characters, especially in issues #220, #223 and #265. Storm **ranks 5<sup>th</sup>**.",
    "**Magneto** was ranked by IGN as the *Greatest Comic Book Villain of All Time*. And even though he only appears from time to time he **ranks 2<sup>nd</sup>**—<br>4 ranks higher than his friend and opponent Professor X!",
    'The **3<sup>rd</sup> most popular X-men character Nightcrawler** gets injured during the "Mutant Massacre"  and fell into a coma after an attack from Riptide in issue #211.'
  ),
  char_popular = c("Gambit", "Wolverine", "Storm", "Magneto", "Nightcrawler"),
  costume = "costumed",
  vjust = c(.5, .5, .4, .36, .38)
) %>%
  mutate(
    parameter = factor(parameter, levels = levels),
    char_costume = if_else(
      char_popular == "Storm",
      glue::glue("{char_popular} ({costume})"),
      glue::glue("{char_popular} ({costume})   ")
    ),
    char_costume = factor(char_costume, levels = levels(df_best_stream_fct$char_costume))
  )

g <- df_best_stream_fct %>%
  ggplot(
    aes(
      issue, value,
      color = char_costume,
      fill = char_costume
    )
  ) +
  geom_stream(
    geom = "contour",
    color = "white",
    size = 1.25,
    bw = .45 # Controls smoothness
  ) +
  geom_stream(
    geom = "polygon",
    bw = .45,
    size = 0
  ) +
  scale_color_manual(
    expand = c(0, 0),
    values = pal,
    guide = "none"
  ) +
  scale_fill_manual(
    values = pal,
    name = NULL
  ) +
  facet_grid( ## needs facet_grid for space argument
    parameter ~ .,
    scales = "free_y",
    space = "free"
  )

g