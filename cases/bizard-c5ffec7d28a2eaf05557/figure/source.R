# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# warpbreaks
warpbreaks <- read.csv(gzfile("data/001-warpbreaks.gz"), check.names=FALSE)
warpbreaks <- warpbreaks %>%
  mutate(breaks = as.character(breaks))

# Convert nested dataframe data to side list data and then draw a tree diagram.
edges_level1_2 <- warpbreaks %>%
  select(wool, tension) %>%
  distinct() %>%
  rename(from = wool, to = tension)

edges_level2_3 <- warpbreaks %>%
  select(tension, breaks) %>%
  distinct() %>%
  rename(from = tension, to = breaks)

edge_list <- bind_rows(edges_level1_2, edges_level2_3) # merge
edge_list_unique <- edge_list[edge_list$from != "B",]
edge_list_unique$to <- make.unique(edge_list_unique$to)


# Create a graph object
mygraph_unique <- graph_from_data_frame(edge_list_unique)

# Hierarchical grouping
V(mygraph_unique)$group <- case_when(
  V(mygraph_unique)$name %in% unique(warpbreaks$wool) ~ "Group 1", # root node wool
  str_detect(V(mygraph_unique)$name, "^[LMH]") ~ "Group 2", # First layer of tension
  str_detect(V(mygraph_unique)$name, "^[0-9]") ~ "Group 3", # Second layer breaks
  TRUE ~ "Group 4" # Additional correction layer
)
V(mygraph_unique)$color <- case_when(
  V(mygraph_unique)$group == "Group 1" ~ "red",
  V(mygraph_unique)$group == "Group 2" ~ "yellow",
  V(mygraph_unique)$group == "Group 3" ~ "green",
  V(mygraph_unique)$group == "Group 4" ~ "blue"
)

# mtcars
mtcars %>% 
  select(mpg, cyl, disp) %>% 
  dist() %>% 
  hclust() %>% 
  as.dendrogram() -> mtcars_dend # Clustering using 3 variables

# TCGA-BRCA.star_counts.tsv
data <- read.csv("data/002-TCGA-BRCA.star_counts.tsv.gz", header = TRUE, sep = "")
expression_subset <- data[1:20,2:21]
colnames(expression_subset) <- substr(colnames(data)[2:21], 6, nchar(colnames(data)[2:21]))

distance_matrix <- dist(t(expression_subset), method = "euclidean") # Calculate Euclidean distance
cluster_result <- hclust(distance_matrix, method = "complete") # Hierarchical clustering using hclust

sample_type <- substr(colnames(expression_subset), nchar(colnames(expression_subset)), nchar(colnames(expression_subset)))
colors <- ifelse(sample_type == "A", "red", "blue")
brca_dend <- as.dendrogram(cluster_result)
brca_dend <- brca_dend %>%
  color_labels(col = colors)

#| label: fig1dendrogram
#| fig-cap: "Tree diagram of hierarchical data"
#| out.width: "95%"
#| warning: false
#| message: false

ggraph(mygraph_unique, layout = 'dendrogram', circular = FALSE) + 
  geom_edge_diagonal() +
  geom_node_point() +
  theme_void()

#| label: fig2circular
#| fig-cap: "Custom tree diagram"
#| out.width: "95%"
#| warning: false
#| message: false

ggraph(mygraph_unique, layout = 'dendrogram', circular = TRUE) + 
  geom_edge_diagonal() +
  theme_void() 

#| label: fig3edge_link
#| fig-cap: "Choose different edge styles"
#| out.width: "95%"
#| warning: false
#| message: false

ggraph(mygraph_unique, layout = 'dendrogram', circular = FALSE) + 
  geom_edge_link() + 
  theme_void() 

#| label: fig4node_text
#| fig-cap: "Add labels and nodes"
#| out.width: "95%"
#| warning: false
#| message: false

ggraph(mygraph_unique, layout = 'dendrogram') + 
  geom_edge_diagonal() + 
  geom_node_text(aes(label = name, filter = leaf), angle = 90, hjust = 1, nudge_y = -0.04) + 
  geom_node_point(aes(filter = leaf), alpha = 0.6) + 
  ylim(-0.5, NA) + 
  theme_void()

#| label: fig5node_point
#| fig-cap: "Add color or shape to the tree diagram"
#| out.width: "95%"
#| warning: false
#| message: false

ggraph(mygraph_unique, layout = 'dendrogram') + 
  geom_edge_diagonal() +
  geom_node_text(aes(label = name, color = color, filter = leaf), angle = 90, hjust = 1, nudge_y = -0.1) +
  geom_node_point(aes(color = color), alpha = 0.6) + 
  ylim(-0.6, NA) + 
  theme_void() +
  theme(legend.position = "none")

#| label: fig6CollapsibleTree
#| fig-cap: "Interactive tree diagram"
#| out.width: "95%"
#| warning: false
#| message: false

p <- collapsibleTree(warpbreaks, c("wool", "tension", "breaks"))
p

#| label: fig7Basehclust
#| fig-cap: "Basic tree diagram"
#| out.width: "95%"
#| warning: false
#| message: false

plot(cluster_result, main = "Hierarchical Clustering of TCGA-BRCA Samples", 
     xlab = "Samples", ylab = "Height", sub = "", cex = 0.8)

#| label: fig8Zoom
#| fig-cap: "Zoom Group"
#| out.width: "95%"
#| warning: false
#| message: false

dhc <- as.dendrogram(cluster_result)
par(mar = c(8, 4, 4, 2))
plot(dhc[[2]], main = "Zoom on a Part of the Dendrogram")

#| label: fig9Color
#| fig-cap: "Colors and Legends"
#| out.width: "95%"
#| warning: false
#| message: false

par(mar = c(8, 4, 4, 2))
plot(brca_dend, main = "Hierarchical Clustering of TCGA-BRCA Samples", xlab = "", ylab = "", sub = "", cex = 0.8)
legend("topright", 
       legend = c("Tumor (A)", "Normal (B)"), 
       col = c("red", "blue"), 
       pch = 20, 
       bty = "n",  
       pt.cex = 1.5, 
       cex = 0.8, 
       text.col = "black", 
       horiz = FALSE, 
       inset = c(0, 0.1)) # Add legend

#| label: fig10Basedendextend
#| fig-cap: "Basic tree diagram"
#| out.width: "95%"
#| warning: false
#| message: false

par(mar=c(7,3,1,1)) 
plot(mtcars_dend)

#| label: fig11set
#| fig-cap: "Custom tree diagram"
#| out.width: "95%"
#| warning: false
#| message: false

# Left image
mtcars_dend %>% 
  # Custom branches
  set("branches_col", "grey") %>% set("branches_lwd", 3) %>%
  # Custom Leaf
  set("labels_col", "orange") %>% set("labels_cex", 0.8) %>%
  plot()

# middle image
mtcars_dend %>% 
  set("nodes_pch", 19)  %>% 
  set("nodes_cex", 0.7) %>% 
  set("nodes_col", "orange") %>% 
  plot()

# right image
mtcars_dend %>% 
  set("leaves_pch", 19)  %>% 
  set("leaves_cex", 0.7) %>% 
  set("leaves_col", "skyblue") %>% 
  plot()

#| label: fig12rect.dendrogram
#| fig-cap: "Highlight clusters"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-height: 8
#| fig-width: 8

par(mar=c(1,1,1,8))
mtcars_dend %>%
  set("labels_col", value = c("skyblue", "orange", "grey"), k=3) %>%
  set("branches_k_color", value = c("skyblue", "orange", "grey"), k = 3) %>%
  plot(horiz=TRUE, axes=FALSE)
abline(v = 350, lty = 2)

#| label: fig13rect.dendrogram
#| fig-cap: "Highlight with a rectangle"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-height: 8
#| fig-width: 8

# Highlight with a rectangle
par(mar=c(9,1,1,1))
mtcars_dend %>%
  set("labels_col", value = c("skyblue", "orange", "grey"), k=3) %>%
  set("branches_k_color", value = c("skyblue", "orange", "grey"), k = 3) %>%
  plot(axes=FALSE)
rect.dendrogram( mtcars_dend, k=3, lty = 5, lwd = 0, x=1, col=rgb(0.1, 0.2, 0.4, 0.1) ) 

#| label: fig14colored_bars
#| fig-cap: "Comparison with expected clustering"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-height: 8
#| fig-width: 8

my_colors <- ifelse(mtcars$am==0, "forestgreen", "green")

par(mar=c(10,1,1,1))
mtcars_dend %>%
  set("labels_col", value = c("skyblue", "orange", "grey"), k=3) %>%
  set("branches_k_color", value = c("skyblue", "orange", "grey"), k = 3) %>%
  set("leaves_pch", 19)  %>% 
  set("nodes_cex", 0.7) %>% 
  plot(axes=FALSE)

colored_bars(colors = my_colors, dend = mtcars_dend, rowLabels = "am")