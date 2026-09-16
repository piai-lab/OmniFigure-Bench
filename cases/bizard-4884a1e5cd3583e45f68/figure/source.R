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

#| message: false

## Adjacency matrix (square matrix)-----
set.seed(10)
data1 <- matrix(sample(0:2, 25, replace=TRUE), nrow=5)
colnames(data1) = rownames(data1) = LETTERS[1:5]
# Create a graph
network1 <- graph_from_adjacency_matrix(data1)

data1



## Incident matrix (rows and columns are not necessarily equal; by default, rows are oriented to columns).-----
set.seed(1)
data2 <- matrix(sample(0:2, 15, replace=TRUE), nrow=3)
colnames(data2) <- letters[1:5] # lowercase letters
rownames(data2) <- LETTERS[1:3] # uppercase letter
# Create a graph
network2 <- graph_from_incidence_matrix(data2)

data2



## Edge list (two columns represent source and destination respectively)-----
links <- data.frame(
source=c("A","A", "A", "A", "A","F", "B"),
  target=c("B","B", "C", "D", "F","A","E")
)
# Create a graph
network3 <- graph_from_data_frame(d=links, directed=F) 

links


## Linked text list----
network4 <- graph_from_literal( A-B-C-D, E-A-E-A, D-C-A, D-A-D-C )

#| label: fig1Plotdata
#| fig-cap: "Four data types of drawing examples"
#| out.width: "95%"
#| warning: false
#| fig-width: 8
#| fig-height: 8

# plot----
par(mfrow=c(2,2), mar=c(1,1,1,1))
plot(network1, main="Adjacency matrix (square matrix)")
plot(network2, main="Incident matrix")
plot(network3, main="Edge List")
plot(network4, main="Linked text list")