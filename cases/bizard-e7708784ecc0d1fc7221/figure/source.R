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

#| label: fig6mapsize
#| fig-cap: "Node size maps to number of connections"
#| out.width: "95%"
#| warning: false

## The node size corresponds to the number of links (degree function).----
# Calculate the number of links
deg <- degree(network_pmat, mode="all")

# plot
plot(network_pmat, 
     vertex.size=deg*6,
     layout=layout.circle, 
     vertex.color=rgb(0.1,0.7,0.8,0.5),
     edge.width=E(network_pmat)$value*0.5)