# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")
ggseqlogo_sample <- read.csv(gzfile("data/001-ggseqlogo_sample.gz"), check.names=FALSE)

head(pfms_dna,n = 1)

head(seqs_aa, n = 1)[[1]][1:3]

#| label: fig-1BasicMotif
#| fig-cap: "Basic Motif"
#| out.width: "95%"
#| warning: false

# Using sequence vectors
ggseqlogo(seqs_dna$MA0001.1)
# Using PFM matrix
ggseqlogo(pfms_dna$MA0018.2)
# Plotting using ggplot syntax
ggplot() + geom_logo( seqs_dna$MA0001.1 ) + theme_logo()

#| label: fig-2MultiMotif
#| fig-cap: "Multi-motif plot"
#| out.width: "95%"
#| warning: false

# Draw multiple motifs
ggseqlogo(seqs_dna, ncol=4)

# Equivalent to
p <- ggplot() + geom_logo(seqs_dna) + theme_logo() + 
  facet_wrap(~seq_group, ncol=4, scales='free_x')