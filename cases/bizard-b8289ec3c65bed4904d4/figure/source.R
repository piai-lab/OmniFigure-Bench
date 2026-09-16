# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Example data
pig60K <- read.csv(gzfile("data/001-pig60K.gz"), check.names=FALSE)
data <- pig60K

# Data preview
head(data, 5)

#| label: fig-1GwasSnpCircos
#| fig-cap: "SNP screening genome circular map"
#| out.width: "95%"
#| warning: false

# SNP screening genome circular map
CMplot(
  data,
  type = "p",
  plot.type = "c",
  chr.labels = paste("Chr", c(1:18, "X", "Y"), sep = ""),
  r = 8,
  cir.axis = TRUE,
  outward = TRUE,
  cir.axis.col = "black",
  cir.chr.h = 2,
  chr.den.col = "black",
  file.output = FALSE,
  verbose = FALSE,
  mar = c(0,0,0,0)
)