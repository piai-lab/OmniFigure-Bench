# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load data
data <- data.table::fread(jsonlite::read_json("data/001-data.json")$exampleData$textarea[[1]])
data <- as.data.frame(data)

# convert data structure
data <- data[!is.na(data[, 1]), ]
idx <- duplicated(data[, 1])
data[idx, 1] <- paste0(data[idx, 1], "--dup-", cumsum(idx)[idx])
rownames(data) <- data[, 1]
data <- data[, -1]
str2num_df <- function(x) {
  final <- NULL
  for (i in seq_len(ncol(x))) {
    final <- cbind(final, as.numeric(x[, i]))
  }
  colnames(final) <- colnames(x)
  return(final)
}
tmp <- str2num_df(t(data))
corr <- round(cor(tmp, use = "na.or.complete", method = "pearson"), 3)
p_mat <- round(cor_pmat(tmp, method = "pearson"), 3)

# View data
head(data)

#| label: fig-1Cor-heatmap
#| fig-cap: "Correlation Heatmap"
#| out.width: "95%"
#| fig-height: 9
#| fig-width: 9
#| warning: false
#| message: false

# Correlation Heatmap
p <- ggcorrplot(
  corr,
  colors = c("#4477AA", "#FFFFFF", "#BB4444"),
  method = "circle",
  hc.order = T,
  hc.method = "ward.D2",
  outline.col = "white",
  ggtheme = theme_bw(),
  type = "upper",
  lab = F,
  lab_size = 3,
  legend.title = "Correlation"
  ) +
  ggtitle("Cor Heatmap Plot") +
  theme(text = element_text(family = "Arial"),
        plot.title = element_text(size = 12,hjust = 0.5),
        axis.title = element_text(size = 12),
        axis.text = element_text(size = 10),
        axis.text.x = element_text(angle = 45, hjust = 1, vjust = 1),
        legend.position = "right",
        legend.direction = "vertical",
        legend.title = element_text(size = 10),
        legend.text = element_text(size = 10))
p