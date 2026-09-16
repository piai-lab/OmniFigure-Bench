# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load data
data <- data.table::fread(jsonlite::read_json("data/001-data.json")$exampleData$textarea[[1]])
data <- as.data.frame(data)

# Convert data structure
colnames(data) <- c("group", "xvalue", "yvalue1", "yvalue2")
data$yvalue <- (data$yvalue1 + data$yvalue2) / 2

# View data
head(data)

#| label: fig-1ribbon
#| fig-cap: "Ribbon"
#| out.width: "95%"
#| fig-height: 5
#| fig-width: 8
#| warning: false
#| error: false
#| message: false

# Ribbon
p <- ggplot(data, aes(xvalue, yvalue, fill = group)) +
  geom_ribbon(alpha = 0.2, aes(ymin = yvalue1, ymax = yvalue2)) +
  geom_line(aes(y = yvalue, color = group), lwd = 1) +
  geom_line(aes(y = yvalue1, color = group), linetype = "dotted") +
  geom_line(aes(y = yvalue2, color = group), linetype = "dotted") +
  ylab("y axis value") +
  xlab("x axis value") +
  ggtitle("Ribbon Plot") +
  scale_fill_manual(values = c("#e04d39","#5bbad6")) +
  scale_color_manual(values = c("#e04d39","#5bbad6")) +
  theme_stata() +
  theme(text = element_text(family = "Arial"),
        plot.title = element_text(size = 12,hjust = 0.5),
        axis.title = element_text(size = 12),
        axis.text = element_text(size = 10),
        axis.text.x = element_text(angle = 0, hjust = 0.5,vjust = 1),
        legend.position = "right",
        legend.direction = "vertical",
        legend.title = element_text(size = 10),
        legend.text = element_text(size = 10))
 
p