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

#| label: fig3layout
#| fig-cap: "Layout"
#| out.width: "95%"
#| warning: false

# Layout ----
# Generate random data
data4 <- matrix(sample(0:1, 400, replace=TRUE, prob=c(0.8,0.2)), nrow=20)
network6 <- graph_from_adjacency_matrix(data4 , mode='undirected', diag=F )

# Different layouts
par(mfrow=c(2,2), mar=c(1,1,1,1))
plot(network6, layout=layout.sphere, main="sphere")
plot(network6, layout=layout.circle, main="circle")
plot(network6, layout=layout.random, main="random")
plot(network6, layout=layout.fruchterman.reingold, main="fruchterman.reingold")