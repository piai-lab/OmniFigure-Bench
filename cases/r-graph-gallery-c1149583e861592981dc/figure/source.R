# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center")

library(igraph)
# Create a simple graph
g <- make_ring(10)
# Plot the graph

layout <- read.csv(gzfile("data/001-layout.gz"), check.names=FALSE)

plot(g, vertex.size = 30, vertex.label = 1:10, vertex.color = "lightblue", edge.arrow.size = 0.5)

library(igraph)
set.seed(1)

# Create a graph from an adjacency matrix
data <- matrix(sample(0:2, 25, replace = TRUE), nrow = 5)
colnames(data) <- rownames(data) <- LETTERS[1:5]
network <- graph_from_adjacency_matrix(data)

# Create a graph from an incidence matrix
data <- matrix(sample(0:2, 15, replace = TRUE), nrow = 3)
colnames(data) <- letters[1:5]
rownames(data) <- LETTERS[1:3]
network <- graph_from_incidence_matrix(data)

# Create a graph from an edge list
links <- data.frame(
  source = c("A", "A", "A", "A", "A", "F", "B"),
  target = c("B", "B", "C", "D", "F", "A", "E")
)
network <- graph_from_data_frame(d = links, directed = F)

# Create a random graph
g <- sample_gnm(10, 20)
plot(g)

# Use a force-directed layout
layout <- layout_with_fr(g)
plot(g, layout = layout)