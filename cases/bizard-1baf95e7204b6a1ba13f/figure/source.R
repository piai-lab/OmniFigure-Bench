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

#| label: fig3Complex
#| fig-cap: "Drawing complex graph structures"
#| out.width: "95%"
#| warning: false
#| fig-width: 12
#| fig-height: 6

# Co-authored Network Data Processing and Graphics
# 1.Data layout transformation
connect <- data_dif %>% # connect stores the edge information of the nodes.
  gather(key = "to", value = "value", -1) %>% # Use this method to convert the data excluding the first column into two columns (one column for column names and one column for values).
  mutate(to = gsub("\\.", " ", to)) %>% # Change the column name format from "to" to be consistent with "from".
  na.omit() # Remove NA value

# 2.Node statistics
coauth <- # coauth stores node names and in/out degree information; grouping information will be added later.
  c(as.character(connect$from), as.character(connect$to)) %>%
  as.tibble() %>% # Similar to a data frame type, column names default to "value" —
  group_by(value) %>% # Group by "value"
  summarize(n = n()) # Count the in-degree and out-degree of node names
colnames(coauth) <- c("name", "n") # Change column name

# 3.Grouping nodes
mygraph <- graph_from_data_frame(connect, vertices = coauth, directed = FALSE) # Generate a graph
com <- walktrap.community(mygraph) # Grouping based on the path size of the nodes————
# Add group information to Coauth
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
  geom_edge_arc(edge_colour = "black", edge_alpha = 0.2, edge_width = 0.3, fold = TRUE) +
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