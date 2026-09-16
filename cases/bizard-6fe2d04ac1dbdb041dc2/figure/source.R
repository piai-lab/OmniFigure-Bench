# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

#GO BP
data_BP <- readr::read_csv("data/001-data_BP.csv.gz")

#flare
data_edges <- flare$edges
data_vertices <- flare$vertices

#KEGG
data_KEGG <- readr::read_csv("data/002-data_KEGG.csv.gz")

#KEGG_type
data_KEGG_type <- readr::read_csv("data/003-data_KEGG_type.csv.gz")
data_KEGG_type$pvalue_log <- -log10(data_KEGG_type$pvalue)
summary(data_KEGG_type)
data_KEGG_type1 <- data_KEGG_type %>%
  dplyr::select(type, subtype, PW, pvalue_log, NES) %>%
  arrange(type, subtype)

#| label: fig3Background
#| fig-cap: "Custom Background"
#| out.width: "95%"
#| warning: false
#| fig-width: 8
#| fig-height: 8

## Custom Background
# Color mapping data values
data_KEGG1 <- data_KEGG
data_KEGG1$pvalue_log <- -log10(data_KEGG1$pvalue)
packing_KEGG <- circleProgressiveLayout(data_KEGG1$pvalue_log, sizetype='area' )


# Merging plotting data
data_BUBBLE_KEGG <- cbind(data_KEGG1, packing_KEGG)

# Generate the coordinates of each vertex of the circle, where npoint is the number of vertices.
dat.gg_KEGG <- circleLayoutVertices(packing_KEGG, npoints=50)

# value maps to NES value
dat.gg_KEGG$NES <- rep(data_KEGG1$NES, each=51) 


p3 <- ggplot() + 
  geom_polygon(data = dat.gg_KEGG, aes(x, y, group = id, fill=NES),
               colour = "grey", alpha = 0.6, size=.5) +
  scale_fill_distiller(palette = "Spectral", direction = 1 ) +

# Add labels + control size
  geom_label(data = data_BUBBLE_KEGG, 
             aes(x, y, size=pvalue_log, label = str_wrap(PW,width = 15)),
             show.legend = FALSE) +
  scale_size_continuous(range = c(1.5,2)) +

# Theme, Custom
  theme_void()  + 
  theme(
    legend.text = element_text(colour="white", size = 10),
    plot.background = element_rect(fill="black"),
    plot.title = element_text(color="grey", hjust=0.5,size = 20)
  ) + 
  coord_equal() +
  ggtitle("Custom Background")

p3

#| label: fig5Multi
#| fig-cap: "Multi-level circular packing chart"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 8
#| fig-height: 8

# Point dataset
rstat_nodes_KEGG <- data.frame(name = c("KEGG Pathways",
                                        unique(data_KEGG_type1$type), 
                                        unique(data_KEGG_type1$subtype),
                                        unique(data_KEGG_type1$PW)), 
                               pvalue_log = c(rep(0,22),data_KEGG_type1$pvalue_log),
                               NES = c(rep(0,22),data_KEGG_type1$NES),
                               label = c("KEGG Pathways",
                                         unique(data_KEGG_type1$type), 
                                         unique(data_KEGG_type1$subtype),
                                         unique(data_KEGG_type1$PW)))


# Start creating the edge dataset
edges1 <- rep("KEGG Pathways", length(unique(data_KEGG_type1$type)))

# Create functions for batch processing
fcount1 <- function(n){
  data1 <- filter(data_KEGG_type1, data_KEGG_type1$type == unique(data_KEGG_type1$type)[n])
  count <- length(unique(data1$subtype)) 
  result <- rep(unique(data_KEGG_type1$type)[n], count)
return(result)
}

edges2<- NULL
for(i in seq(1, 6)){
  edges2 <- c(edges2,fcount1(i))
  #print(edges2)
}


# Create functions for batch processing
fcount2 <- function(n){
  data1 <- filter(data_KEGG_type1, data_KEGG_type1$subtype == unique(data_KEGG_type1$subtype)[n])
  count <- length(unique(data1$PW)) 
  result <- rep(unique(data_KEGG_type1$subtype)[n], count)
return(result)
}

edges3<- NULL
for(i in seq(1,15)){
  edges3 <- c(edges3,fcount2(i))
  #print(edges3)
}


edgesa <- unique(data_KEGG_type1$type)


# Create functions for batch processing
fcounta <- function(n){
  data1 <- filter(data_KEGG_type1, data_KEGG_type1$type == unique(data_KEGG_type1$type)[n])
  result <- unique(data1$subtype)
return(result)
}

edgesb<- NULL
for(i in seq(1, 6)){
  edgesb <- c(edgesb,fcounta(i))
  #print(edgesb)
}


# Create functions for batch processing
fcountb <- function(n){
  data1 <- filter(data_KEGG_type1, data_KEGG_type1$subtype == unique(data_KEGG_type1$subtype)[n])
  result <- unique(data1$PW)
return(result)
}

edgesc<- NULL
for(i in seq(1, 15)){
  edgesc <- c(edgesc,fcountb(i))
  #print(edgesc)
}

# edges dataset
rstat_edges_KEGG <- data.frame(from = c(edges1, edges2, edges3),
                               to = c(edgesa, edgesb, edgesc))

# Creating igraph graphs
mygraph_KEGG <- graph_from_data_frame( rstat_edges_KEGG, vertices=rstat_nodes_KEGG )

# plot
ggraph(mygraph_KEGG, layout = 'circlepack', weight = pvalue_log ) + # The size of the bubble corresponds to the value of the value.
  geom_node_circle(aes(fill = NES)) +
  theme_void()+
  geom_node_text( aes(filter=leaf, size=pvalue_log, 
                      label = str_wrap(label,width = 10)), 
                  show.legend = FALSE) +
  scale_size_continuous(range = c(1.5,2)) + 
  scale_fill_viridis(alpha = 0.5) +
  ggtitle("KEGG pathway multi-level classification") +
  theme(plot.title = element_text(color="black", hjust=0.5,size = 20))