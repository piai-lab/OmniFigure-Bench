# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| label: fig-1.2GeneGroup
#| fig-cap: "Plot a set of genes"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 6

# Plot a set of genes
df <- subset(example_genes, molecule == "Genome4")
df$end <- df$end-df$start
df$start <- 1

df <- read.csv(gzfile("data/001-df.gz"), check.names=FALSE)

ggplot(df, aes(xmin = start, xmax = end, y = gene)) +
    geom_gene_arrow()