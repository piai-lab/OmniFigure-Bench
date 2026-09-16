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

library(ggraph)
graph <- as_tbl_graph(highschool) |> 
    mutate(Popularity = centrality_degree(mode = 'in'))

ggraph(graph, layout = 'fr') +
  geom_edge_link() +
  geom_node_point(aes(color = Popularity, size=10)) +
  theme_graph(background = 'white')

library(ggraph)
graph <- as_tbl_graph(highschool)

ggraph(graph) +
  geom_edge_link(aes(color = factor(year))) +
  geom_node_point() +
  theme_graph(background = 'white')

library(ggraph)

ggraph(graph, layout = 'linear', circular = TRUE) + 
  geom_edge_arc(aes(colour = factor(year))) + 
  coord_fixed() +
  theme_graph(background = 'white')

library(ggraph)
graph <- tbl_graph(flare$vertices, flare$edges)

ggraph(graph, 'treemap', weight = size) + 
  geom_node_tile(aes(fill = depth), size = 0.2) +
  theme_graph(background = 'white')

graph <- read.csv(gzfile("data/001-graph.gz"), check.names=FALSE)
