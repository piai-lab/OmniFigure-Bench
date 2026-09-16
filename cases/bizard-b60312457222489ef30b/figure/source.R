# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| warning: false

# Load data
data <- data.table::fread(jsonlite::read_json("data/001-data.json")$exampleData$textarea[[1]])
data <- as.data.frame(data)

# convert data structure
data_melt <- melt(data, id.vars = colnames(data)[1])
data_melt[, 1] <- factor(data_melt[, 1], level = unique(data_melt[, 1]))

# View data
head(data)

#| label: fig-1Barplot-line-multiple1
#| fig-cap: "Multiple Line"
#| out.width: "95%"
#| fig-height: 5
#| fig-width: 8
#| warning: false

# Multiple Line
p <- ggplot(data = data_melt, aes(x = age, y = value, group = variable,
                                  colour = variable)) +
  geom_line(alpha = 1, size = 1) +
  geom_point(aes(shape = variable), alpha = 1, size = 3) +
  labs(title = "Line (Multiple)", x = "X Lable", y = "Value") +
  scale_color_manual(values = c("#3B4992FF","#EE0000FF","#008B45FF","#631879FF",
                               "#008280FF","#BB0021FF")) +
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

#| label: fig-1Barplot-line-multiple2
#| fig-cap: "Multiple Barplot"
#| out.width: "95%"
#| fig-height: 5
#| fig-width: 8
#| warning: false

# Multiple Barplot
p <- ggplot(data = data_melt, aes(x = age, y = value, fill = variable)) +
  geom_bar(stat = "identity", position = position_dodge(), colour = "black",
           alpha = 1) +
  labs(title = "", x = "X Lable", y = "Value") +
  
  scale_fill_manual(values = c("#3B4992FF","#EE0000FF","#008B45FF","#631879FF",
                               "#008280FF","#BB0021FF")) +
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