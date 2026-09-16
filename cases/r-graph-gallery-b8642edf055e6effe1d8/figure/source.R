# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE)

library(ggplot2)
library(ggsankey)

df <- mtcars %>%
  make_long(cyl, vs, am, gear, carb)


df_long <- read.csv(gzfile("data/001-df_long.gz"), check.names=FALSE)

ggplot(df, aes(x = x, next_x = next_x, node = node, next_node = next_node, fill = factor(node), label = node)) +
  geom_sankey(flow.alpha = .6,
              node.color = "gray30") +
  geom_sankey_label(size = 3, color = "white", fill = "gray40") +
  scale_fill_viridis_d(drop = FALSE) +
  theme_sankey(base_size = 18) +
  labs(x = NULL) +
  theme(legend.position = "none",
        plot.title = element_text(hjust = .5)) +
  ggtitle("Car features")

library(tidyverse)
library(ggsankey)

# Create a simple dataset about education and career paths
df <- data.frame(
  education = c(rep("High School", 40), rep("Bachelor", 35), rep("Master", 25)),
  field = c(rep("Science", 20), rep("Arts", 20), rep("Business", 30), rep("Engineering", 30)),
  job = c(rep("Research", 25), rep("Teaching", 25), rep("Industry", 30), rep("Consulting", 20))
)

# Convert to long format for Sankey diagram
df_long <- df %>%
  make_long(education, field, job)

# Create the diagram
ggplot(df_long, 
       aes(x = x, 
           next_x = next_x, 
           node = node, 
           next_node = next_node,
           fill = factor(node))) +
  geom_sankey() +
  scale_fill_discrete(drop=FALSE)

ggplot(df_long, 
       aes(x = x, 
           next_x = next_x, 
           node = node, 
           next_node = next_node,
           fill = factor(node))) +
  geom_sankey(alpha = 0.8) +
  scale_fill_viridis_d(option = "plasma", name = "Category") +
  theme_sankey(base_size = 14) +
  labs(title = "Education to Career Path Flow",
       x = NULL) +
  theme(legend.position = "bottom",
        legend.title = element_text(hjust = 0.5),
        legend.box.just = "center",
        plot.title = element_text(hjust = 0.5),
        axis.text.y = element_blank(),
        axis.ticks = element_blank()) +
  scale_x_discrete(labels = c("Education", "Field", "Job"))

ggplot(df_long, 
       aes(x = x, 
           next_x = next_x, 
           node = node, 
           next_node = next_node,
           fill = factor(node),
           label = node)) +
  geom_alluvial(flow.alpha = .6) +
  geom_alluvial_text(size = 3, color = "black", space = 0.5) +  # Adjusted space and changed text color
  scale_fill_viridis_d(option = "plasma", drop = FALSE) +
  theme_alluvial(base_size = 18) +
  labs(x = NULL) +
  theme(legend.position = "none",
        plot.title = element_text(hjust = .5)) +
  ggtitle("Education to Career Pathways") +
  scale_x_discrete(labels = c("Education", "Field", "Job"))