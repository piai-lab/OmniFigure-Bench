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

#| label: fig-2GwasSnpDensity
#| fig-cap: "SNP Chromosome Density Map"
#| out.width: "95%"
#| warning: false
#| message: false

# SNP Chromosome Density Map
CMplot(
  data,
  plot.type = "d",
  bin.size = 1e6,
  chr.den.col = c("darkgreen", "yellow", "red"),
  main = "Density",
  file.output = FALSE,
  verbose = FALSE
)

#| label: fig-3GwasSnpManhattan
#| fig-cap: "Manhattan plot for SNP screening"
#| out.width: "95%"
#| warning: false
#| message: false

# Manhattan plot for SNP screening
CMplot(
  data,
  type = "p",
  plot.type = "m",
  LOG10 = TRUE,
  threshold = NULL,
  file.output = FALSE,
  verbose = FALSE,
  chr.labels.angle = 45
)

#| label: fig-4GwasSnpQQ
#| fig-cap: "QQ plot based on SNP"
#| out.width: "95%"
#| warning: false
#| message: false

# QQ plot based on SNP
CMplot(
  data,
  plot.type = "q",
  box = FALSE,
  conf.int = TRUE,
  conf.int.col = NULL,
  threshold.col = "red",
  threshold.lty = 2,
  file.output = FALSE,
  verbose = FALSE
)