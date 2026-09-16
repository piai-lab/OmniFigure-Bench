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

#| label: fig5weight
#| fig-cap: "The thickness of the arc is defined according to the edge weight"
#| out.width: "95%"
#| warning: false
#| fig-width: 12
#| fig-height: 6

# 1.Edge information is extracted from the PPI data table, and the combined score value is used as the weight.
data_ppi <- data_ppi[, c(9, 3)] # Extract columns 3 and 9
data_ppi$from <- gsub(" \\(.*", "", data_ppi[, 1]) # Extract the left-hand node name of name
data_ppi$to <- gsub(".*\\) ", "", data_ppi[, 1]) # Extract the right-hand node name of name
connect <- data_ppi[, -1] # Remove the first column
connect <- connect[, c(2, 3, 1)] # Place the two columns of information at the beginning (from and to columns).

# 2.Node statistics
coauth <- # coauth stores node names and in/out degree information; grouping information will be added later.
  c(as.character(connect$from), as.character(connect$to)) %>%
  as.tibble() %>% # Similar to a data frame type, column names default to "value" —
  group_by(value) %>% # Group by "value"
  summarize(n = n()) # Count the in-degree and out-degree of node names
colnames(coauth) <- c("name", "n") # Change column name

# 3.Grouping nodes
mygraph <- graph_from_data_frame(connect, vertices = coauth, directed = FALSE) # Generate a graph
com <- walktrap.community(mygraph) # Grouping nodes based on their path length —
## Add group information to Coauth
coauth <- coauth %>%
  mutate(grp = com$membership) %>% # Add Groups
  arrange(grp) %>% # Sort by group
  mutate(name = factor(name, name))

# 4.Select the top 15 groups
coauth <- coauth[coauth$grp < 16, ]
# Filter connections that appear only in the first 15 sets of points.
connect <- connect %>%
  filter(from %in% coauth$name) %>%
  filter(to %in% coauth$name)

# 5.Generate a graph
mygraph <- graph_from_data_frame(connect, vertices = coauth, directed = FALSE)
# Generate colors by group
mycolor <- colormap(colormap = colormaps$viridis, nshades = max(coauth$grp))
mycolor <- sample(mycolor, length(mycolor))
# ggraph drawing
ggraph(mygraph, layout = "linear") +
  geom_edge_arc(aes(edge_width = connect$combined_score), edge_colour = "black", edge_alpha = 0.2, fold = TRUE) +
  geom_node_point(aes(size = n, color = as.factor(grp), fill = grp), alpha = 0.5) + # Map n and the grouping variable to size and color.
  scale_size_continuous(range = c(0.5, 8)) + # Set size range
  scale_color_manual(values = mycolor) + # Set the group color
  geom_node_text(aes(label = name), angle = 65, hjust = 1, nudge_y = -1.1, size = 2.3) + # Set node labels and skew them to avoid overlap.
  theme_void() + # Remove background table, axis theme
  theme(
    legend.position = "none", # Remove legend
    plot.margin = unit(c(0, 0, 0.4, 0), "null"),
    panel.spacing = unit(c(0, 0, 3.4, 0), "null")
  ) +
  expand_limits(x = c(-1.2, 1.2), y = c(-5.6, 1.2))