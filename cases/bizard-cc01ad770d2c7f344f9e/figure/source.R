# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# 1.R's built-in data—iris
head(iris)

# 2.Self-built dataset
data_customize <- data.frame(
  individual=paste( "Mister ", seq(1,60), sep=""),
  group=c( rep('A', 10), rep('B', 30), rep('C', 14), rep('D', 6)) ,
  value=sample( seq(10,100), 60, replace=T)
)

# 3.TCGA database (gene expression data for liver cancer)
tcga_circle <- readr::read_csv(
"data/001-tcga_circle.csv.gz")

#| label: fig-Addgap
#| fig-cap: "Add a gap"
#| out.width: "95%"
#| warning: false

# Add a gap
empty_bar <- 20
to_add <- matrix(NA, empty_bar, ncol(tcga_circle))
colnames(to_add) <- colnames(tcga_circle)
tcga_circle_id <- rbind(tcga_circle, to_add)
tcga_circle_id$id <- seq(1, nrow(tcga_circle_id))
# Get the name and y-position of each label
label_data <- tcga_circle_id
# Calculate the angle of the label
number_of_bar <- nrow(label_data)
angle <-  90 - 360 * (label_data$id-0.5) /number_of_bar    
# Calculate the label alignment: right or left?
label_data$hjust <- ifelse( angle < -90, 1, 0)
# Adjust the flip angle BY to be readable
label_data$angle <- ifelse(angle < -90, angle+180, angle)

p <- ggplot(tcga_circle_id, aes(x = id, y = tcga_circle)) +
  geom_bar(stat = "identity", fill=alpha("skyblue", 0.7)) +
  ylim(-10,20) +
  coord_polar(start = 0) +
  theme_minimal() +
  theme(
    axis.text = element_blank (),
    axis.title = element_blank(),
    panel.grid = element_blank (),
    plot.margin = unit(rep(-1,4), "cm")  )+   
  labs(fill = "RowNames", y = "tcga_circle", x = NULL) +
  theme(legend.title = element_blank()) +
  geom_text(data=label_data, 
            aes(x=id, y=tcga_circle+10, label=RowNames, hjust=hjust), 
            color="black", fontface="bold",alpha=0.6, size=2.5, 
            angle= label_data$angle, inherit.aes = FALSE )

p