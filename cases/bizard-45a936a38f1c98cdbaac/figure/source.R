# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load data
data <- data.table::fread(jsonlite::read_json("data/001-data.json")$exampleData[[1]]$textarea[[1]])
data <- as.data.frame(data)

# Convert data structure
data[,3] <- factor(data[,3], levels = unique(data[,3]))
data[,1] <- factor(data[,1], levels = unique(data[,1]))

# View data
head(data)

#| label: fig-1pyramid-stack
#| fig-cap: "Pyramid Stack"
#| out.width: "95%"
#| fig-height: 7
#| fig-width: 6
#| warning: false
#| error: false
#| message: false

# Pyramid Stack
p <- ggplot(data = data, aes(x = age, y = pop, fill = year)) +
  geom_bar(data = data %>% filter(gender == "female") %>% arrange(rev(year)),
           stat = "identity", position = "identity") +
  geom_bar(data = data %>% filter(gender == "male") %>% arrange(rev(year)),
           stat = "identity", position = "identity", mapping = aes(y = -pop)) +
  coord_flip() +
  geom_hline(yintercept = 0) +
  scale_fill_economist() +
  scale_fill_manual(values = c("#e04d39","#5bbad6","#1e9f86")) +
  labs(y = "pop | male (left) - female (right)", x= "") +
  theme_economist(horizontal = FALSE) +
  theme(text = element_text(family = "Arial"),
        plot.title = element_text(size = 12,hjust = 0.5),
        axis.title = element_text(size = 12),
        axis.text = element_text(size = 10),
        axis.text.x = element_text(angle = 0, hjust = 0.5,vjust = 1),
        legend.position = "top",
        legend.direction = "horizontal",
        legend.title = element_text(size = 10),
        legend.text = element_text(size = 10),
        panel.grid.major = element_blank(),
        panel.grid.minor = element_blank())

p