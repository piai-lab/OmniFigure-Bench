# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center")

library(igraph)
# Create a simple graph
g <- make_ring(10)
# Plot the graph

edges <- read.csv(gzfile("data/001-edges.gz"), check.names=FALSE)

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

# Create a weighted graph
edges <- data.frame(
  from = sample(1:10, 20, replace = TRUE),
  to = sample(1:10, 20, replace = TRUE),
  weight = runif(20)
)
g <- graph_from_data_frame(edges, directed = FALSE)

# Plot the weighted graph
plot(g,
  edge.width = E(g)$weight * 8, # Edge width based on weight
  vertex.size = 20,
  vertex.color = "lightblue",
  vertex.label.color = "black",
  edge.color = "gray50",
  layout = layout_in_circle(g)
)