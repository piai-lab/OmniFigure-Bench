# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE, fig.align = "center")

library(circlize)
# Set a seed for reproducibility
set.seed(999)

# Create a sample matrix
mat <- matrix(sample(18, 18), 3, 6)
rownames(mat) <- paste0("S", 1:3)
colnames(mat) <- paste0("E", 1:6)

# Define custom colors for sectors
grid.col <- c(
   S1 = "red", S2 = "green", S3 = "blue",
   E1 = "grey", E2 = "grey", E3 = "grey", E4 = "grey", E5 = "grey", E6 = "grey"
)

# Create a customized chord diagram
chordDiagram(mat, grid.col = grid.col)

library(circlize)

# Set a seed for reproducibility
set.seed(999)

# Create a sample matrix
mat <- matrix(sample(18, 18), 3, 6)
rownames(mat) <- paste0("S", 1:3)
colnames(mat) <- paste0("E", 1:6)

# Create a basic chord diagram
chordDiagram(mat)

library(circlize)

# Create a sample matrix
mat <- matrix(sample(18, 18), 3, 6)
rownames(mat) <- paste0("S", 1:3)
colnames(mat) <- paste0("E", 1:6)

# Create a chord diagram
chordDiagram(mat)

grid.col <- read.csv(gzfile("data/001-grid.col.gz"), check.names=FALSE)
