# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load data
data <- data.table::fread(jsonlite::read_json("data/001-data.json")$exampleData$textarea[[1]])
data <- as.data.frame(data)

# convert data structure
draw_data <- as.matrix(data[, 2:ncol(data)])
row_num <- nrow(draw_data)
col_num <- ncol(draw_data)
col_labels <- colnames(data)
col_labels <- col_labels[2:ncol(data)]
row_labels <- data$name
rm(data)
df <- expand.grid(row = 1:row_num, col = 1:col_num)
df$value <- c(draw_data)

# View data
head(df)

#| label: fig-1Custom-heat-map
#| fig-cap: "Custom Heatmap"
#| out.width: "95%"
#| fig-height: 15
#| fig-width: 25
#| warning: false
#| message: false

# Custom Heatmap
p <- ggplot(df, aes(x = col, y = row, fill = value)) +
  geom_point(shape = 21, size = 8, aes(fill = value), color = "white") +
  scale_fill_gradient(low = "#DDDDDD", high = "#0000F5") +
  guides(fill = guide_colorbar(title = "Value")) +
  theme(
    panel.background = element_rect(fill = "white"),
    panel.grid = element_blank(),
    axis.text = element_text(size = 10),
    axis.ticks = element_blank(),
    axis.title = element_blank()
    ) +
  scale_x_continuous(breaks = 1:col_num, labels = col_labels, position = "top") +
  scale_y_reverse(breaks = 1:row_num, labels = row_labels, position = "left")

p