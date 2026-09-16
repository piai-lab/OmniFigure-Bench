# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

library(ggplot2)
library(ggraph)
library(tidygraph)
graph = as_tbl_graph(highschool)
ggraph(graph) +
  geom_edge_link() +
  geom_node_point() +
  theme_graph(background = 'white')

library(ggraph)
graph = as_tbl_graph(highschool)

ggraph(graph) +
  geom_edge_link() +
  geom_node_point() +
  theme_graph(background = 'white')

graph <- read.csv(gzfile("data/001-graph.gz"), check.names=FALSE)
