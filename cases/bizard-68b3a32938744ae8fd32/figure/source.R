# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# 1.Custom data
# `links` stores edge information, and `nodes` stores node information and node grouping information.
links <- data.frame(
source = c("A", "A", "A", "A", "B", "G", "G", "G", "G"),
  target = c("B", "C", "D", "F", "E", "H", "I", "J", "F")
)
nodes <- data.frame(
  point = c("A", "B", "C", "D", "E", "F", "G", "H", "I", "J"),
  groups = c(
    "group-one", "group-one", "group-one", "group-one", "group-one",
    "group-one", "group-two", "group-two", "group-two", "group-two"
  )
)

head(links)
head(nodes)

# 2.Researchers co-authored network
# Copy the link information to a txt file, read it, and draw the plot.
data_dif <- read.csv("data/001-Arc.txt.gz", header = T, sep = " ")

head(data_dif[,1:5])

# 3.PPI network node and edge data
# Read PPI network information downloaded from GitHub
data_ppi <- read.csv("data/002-string_interactions_short.tsv_1-20default-20edge.csv.gz", header = TRUE)

head(data_ppi[,c(9,3)])

#| label: fig2nodecolor
#| fig-cap: "Map group information to node colors"
#| out.width: "95%"
#| warning: false

# Map group information to node colors
mygraph <- graph_from_data_frame(links, vertices = nodes) # Generated graph
p <- ggraph(mygraph, layout = "linear") +
  geom_edge_arc(edge_colour = "black", edge_alpha = 0.3, edge_width = 0.4) +
  geom_node_point(aes(color = groups), size = 5) +
  geom_node_text(aes(label = name), repel = FALSE, size = 6, nudge_y = -0.15) +
  theme_void() +
  theme(
    legend.position = "none",
    plot.margin = unit(rep(2, 4), "cm")
  )
p