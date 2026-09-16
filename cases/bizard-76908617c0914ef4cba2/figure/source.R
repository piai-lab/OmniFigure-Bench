# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# network_pmat
## Correlation analysis results of various indicators in the Matcars dataset
data_pmat_links<- readr::read_csv("data/001-data_mat.csv.gz")
data_pmat_links <- na.omit(data_pmat_links)
colnames(data_pmat_links) <- c("from", "to", "p.log")

data_pmat_node <- colnames(mtcars)
network_pmat <- graph_from_data_frame(d=data_pmat_links, vertices=data_pmat_node, directed=F) 

# data_mat
## mtcars clustering analysis
## Calculate the correlation coefficient matrix
data_mat <- cor(t(mtcars[,c(1,3:6)]))
## Filtering highly relevant data
data_mat[data_mat<0.995] <- 0

#| label: fig2BasicPlot
#| fig-cap: "Custom nodes, links, and tags"
#| out.width: "95%"
#| warning: false

# Custom----
# Generate random data
set.seed(1)
data3 <- matrix(sample(0:1, 100, replace=TRUE, prob=c(0.8,0.2)), nc=10)
network5 <- graph_from_adjacency_matrix(data3 , mode='undirected', diag=F )

par(mfrow=c(2,2), mar=c(1,1,1,1))

# Default network diagram
plot(network5, main = "Default network diagram")
# Custom Node
plot(network5,
     vertex.color = rgb(0.8,0.2,0.2,0.9),           # color
     vertex.frame.color = "Forestgreen",            # Border color
     vertex.shape=c("circle","square"),             # Node shape, optional:“none”, “circle”, “square”, “csquare”, “rectangle” “crectangle”, “vrectangle”, “pie”, “raster”,  “sphere”
     vertex.size=c(15:24),
     main = "Custom Node"
)
# Custom labels
plot(network5, 
     vertex.label=LETTERS[1:10],                    
     vertex.label.color=c("red","blue"),
     vertex.label.family="Times",                   
     vertex.label.font=c(1,2,3,4),                  
     vertex.label.cex=c(0.5,1,1.5),                 
     vertex.label.dist=0,                           
     vertex.label.degree=0,                         
     main = "Custom labels"
)
# Custom Links
plot(network5,
     edge.color=rep(c("red","pink"),5),           
     edge.width=seq(1,10),                        
     edge.arrow.size=1,                           
     edge.arrow.width=1,                          
     edge.lty=c("solid"),                        
     main = "Custom Links"
)

#| label: fig4mapnode
#| fig-cap: "Variable classification mapping to nodes"
#| out.width: "95%"
#| warning: false

## Mapped to node
# Generate random data
links <- data.frame(
source=c("A","A", "A", "A", "A","J", "B", "B", "C", "C", "D","I"),
  target=c("B","B", "C", "D", "J","A","E", "F", "G", "H", "I","I"),
  importance=(sample(1:4, 12, replace=T))
)
nodes <- data.frame(
  name=LETTERS[1:10],
  carac=c( rep("group1",3),rep("group2",2), rep("group3",5))
)

# igraph
network <- graph_from_data_frame(d=links, vertices=nodes, directed=F) 

# color
coul  <- brewer.pal(3, "Set1") 

# Color vector
my_color <- coul[as.numeric(as.factor(V(network)$carac))]

# plot
plot(network, vertex.color=my_color)

# Add labels
legend("bottomleft", 
       legend=levels(as.factor(V(network)$carac))  , 
       col = coul , bty = "n", pch=20 , pt.cex = 3, cex = 1.5, text.col=coul , 
       horiz = FALSE, inset = c(0.1, 0.1))

#| label: fig5maplink
#| fig-cap: "Variable mapping to link"
#| out.width: "95%"
#| warning: false

## Variable mapping to link
plot(network, vertex.color=my_color, edge.width=E(network)$importance*2 )

legend("bottomleft", 
       legend=levels(as.factor(V(network)$carac))  , 
       col = coul , 
       bty = "n", 
       pch=20 , 
       pt.cex = 3, 
       cex = 1.5, 
       text.col=coul, 
       horiz = FALSE, 
       inset = c(0.1, 0.1))

#| label: fig7mapsize
#| fig-cap: "Clustering results visualization"
#| out.width: "95%"
#| warning: false
#| fig-width: 8
#| fig-height: 8

# Clustering results visualization ----
# Create igraph graph
network <- graph_from_adjacency_matrix( data_mat, weighted=T, mode="undirected", diag=F)

# Colors are used to establish a mapping, with different colors representing different cylinders.
coul <- brewer.pal(nlevels(as.factor(mtcars$cyl)), "Set2")
my_color <- coul[as.numeric(as.factor(mtcars$cyl))]

# plot
par(bg="grey13", mar=c(0,0,0,0))
set.seed(4)
plot(network, 
     vertex.size=12,
     vertex.color=my_color, 
     vertex.label.cex=0.7,
     vertex.label.color="white",
     vertex.frame.color="transparent",
     edge.color=rep(c("red","pink"),5),           
     edge.width=seq(1,10),                      
     edge.arrow.size=1,                           
     edge.arrow.width=1,                         
     edge.lty=c("solid"),
     edge.curved=0.3
)

# Add title and labels
text(0,0,"mtcars network",col="white", cex=1.5)
legend(x=-0.2, y=-0.12, 
       legend=paste( levels(as.factor(mtcars$cyl)), " cylinders", sep=""), 
       col = coul , 
       bty = "n", pch=20 , pt.cex = 2, cex = 1,
       text.col="white" , horiz = F)