# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| label: fig-1.3SubStructure
#| fig-cap: "Plot gene substructure"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 6

# Plot gene substructure

example_genes <- read.csv(gzfile("data/001-example_genes.gz"), check.names=FALSE)


example_subgenes <- read.csv(gzfile("data/002-example_subgenes.gz"), check.names=FALSE)

ggplot(example_genes, aes(xmin = start, xmax = end, y = molecule)) +
    facet_wrap(~ molecule, scales = "free", ncol = 1) +
    geom_gene_arrow(fill = "white") +
    geom_subgene_arrow(data = example_subgenes,
                       aes(fill = gene, xsubmin = from, xsubmax = to),
                       color="black", alpha=.7)