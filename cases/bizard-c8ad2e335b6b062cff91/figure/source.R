# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# TCGA-BRCA.star_counts.tsv
tcga_brca_star_counts <- readr::read_tsv("data/001-TCGA-BRCA.star_counts.tsv.gz")
target_ensembl_ids <- c("ENSG00000012048.23",  # BRCA1
                        "ENSG00000139618.16",  # BRCA2
                        "ENSG00000141736.14",  # ERBB2
                        "ENSG00000121879.6",  # PIK3CA
                        "ENSG00000171862.11",  # PTEN
                        "ENSG00000111537.5")  # AKT1
gene_data <- tcga_brca_star_counts[tcga_brca_star_counts$Ensembl_ID %in% target_ensembl_ids, ]
gene_data <- gene_data[,2:101]
gene_data_t <- t(gene_data)

x <- c(gene_data_t[, 1], gene_data_t[, 3], gene_data_t[, 5])
y <- c(gene_data_t[, 2], gene_data_t[, 4], gene_data_t[, 6])
factor <- rep(c("a", "b", "c"), each = 100)
plot_data <- data.frame(x = x, y = y, factor = factor)

# Berberine_new
berberine_blood_glucose <- readr::read_csv("data/002-Berberine_new.csv.gz")
berberine_blood_glucose <- berberine_blood_glucose %>% na.omit()

blood_glucose_category <- function(value) {
  if (value < 4.5) {
    return("Low")
  } else if (value >= 4.5 & value < 6.5) {
    return("Normal")
  } else if (value >= 6.5 & value <= 11.0) {
    return("Slightly High")
  } else {
    return("High")
  }
}

berberine_blood_glucose$before_category <- sapply(berberine_blood_glucose$before, blood_glucose_category)
berberine_blood_glucose$after_category <- sapply(berberine_blood_glucose$after, blood_glucose_category)

adj_matrix <- table(berberine_blood_glucose$before_category, berberine_blood_glucose$after_category) # Generate adjacency matrix
adj_matrix_df <- as.data.frame(as.table(adj_matrix))

adj_matrix_wide <- adj_matrix_df %>%
  pivot_wider(names_from = Var2, values_from = Freq, values_fill = list(Freq = 0))
adj_matrix_wide_df <- as.data.frame(adj_matrix_wide)
rownames(adj_matrix_wide_df) <- adj_matrix_wide_df$Var1
m <- as.matrix(adj_matrix_wide_df[, -1]) 

#| label: fig2Custom
#| fig-cap: "Custom"
#| out.width: "95%"
#| warning: false
#| message: false

# Set the background and margins of the graphic.
par(
  mar = c(1, 1, 1, 1),           # Set the margins of the graphic
  bg = rgb(0.9, 0.9, 0.9)        # Set the background color of the graphic
)
# initialization
circos.clear()
circos.initialize(factors = plot_data$factor, x = plot_data$x)

# Plot a circular scatter plot
circos.trackPlotRegion(factors = plot_data$factor, y = plot_data$y, track.height = 0.5, panel.fun = function(x, y) {
  circos.axis(
    h = "top",                 # Place the coordinate axes inside or outside the pie chart.
    labels = TRUE,             # Display axis labels
    major.tick = TRUE,         # Display major tick
    labels.cex = 0.5,          # Set the size of the label
    labels.font = 1,           # Set the font of the label
    direction = "outside",     # The scales of the coordinate axes point outwards.
    minor.ticks = 4,           # Set the number of minor ticks
    major.tick.length = 0.08,  # Set the size of the major tick
    lwd = 2                    # Set the width of the axes and tick
  )
})

circos.trackPoints(plot_data$factor, plot_data$x, plot_data$y, col = "#69b3a2", pch = 16, cex = 0.5)

circos.clear()

#| label: fig12direction
#| fig-cap: "Directional layered chord diagram"
#| out.width: "95%"
#| warning: false
#| message: false

# Convert the matrix to long format.
data_long <- as.data.frame(as.table(m)) %>%
  rename(from = Var1, to = Var2, value = Freq)

# Set color
category_colors <- viridis(4)
grid_col <- category_colors[unique(c(data_long$from, data_long$to))]

# Setting parameters for the circular plot
circos.clear()
circos.par(start.degree = 90, gap.degree = 4, track.margin = c(-0.1, 0.1), points.overflow.warning = FALSE)
par(mar = rep(0, 4))

# Draw a circular plot
chordDiagram(
  x = data_long, 
  grid.col = grid_col,
  transparency = 0.25,
  directional = 1,
  direction.type = c("arrows", "diffHeight"), 
  diffHeight  = -0.04,
  annotationTrack = "grid", 
  annotationTrackHeight = c(0.05, 0.1),
  link.arr.type = "big.arrow", 
  link.sort = TRUE, 
  link.largest.ontop = TRUE
)

# Add text and axes
circos.trackPlotRegion(
  track.index = 1, 
  bg.border = NA, 
  panel.fun = function(x, y) {

    xlim = get.cell.meta.data("xlim")
    sector.index = get.cell.meta.data("sector.index")

    # Add a name to each sector
    circos.text(
      x = mean(xlim), 
      y = 3.2, 
      labels = sector.index, 
      facing = "bending", 
      cex = 0.8
    )
  }
)