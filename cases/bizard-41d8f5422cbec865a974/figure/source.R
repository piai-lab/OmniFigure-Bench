# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load data
data <- data.table::fread(jsonlite::read_json("data/001-data.json")$exampleData$textarea[[1]])
data <- as.data.frame(data)

# Convert data structure
colnames(data) <- c("category","ID","term","count","genes","logFC","adj_pval","zscore")
data <- data[!is.na(data$adj_pval),]
data$adj_pval <- as.numeric(data$adj_pval)
data$zscore <- as.numeric(data$zscore)
data$count <- as.numeric(data$count)

# View data
head(data)

#| label: fig-1gobubble
#| fig-cap: "GOCircle Plot"
#| out.width: "95%"
#| fig-height: 8
#| fig-width: 12
#| warning: false
#| error: false
#| message: false
#| eval: false

# GOCircle Plot
p <- function () {
  GOCircle(data, title = "GO Enrichment Circleplot",
           nsub = 10, rad1 = 2, rad2 = 3, table.legend = T, label.size = 5,
           zsc.col = c("#FC8D59","#FFFFBF","#99D594")) + 
    theme(plot.title = element_text(hjust = 0.5))
}
p <- as.ggplot(p)

p