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

#| label: fig-Addgroupgap-size
#| fig-cap: "Arranged by group size"
#| out.width: "95%"
#| warning: false

# Create gaps between each group
empty_bar <- 4
to_add <- data.frame( matrix(NA, empty_bar*nlevels(data_customize$group), ncol(data_customize)) )
colnames(to_add) <- colnames(data_customize)
to_add$group <- rep(levels(data_customize$group), each=empty_bar)
data_customize_id <- rbind(data_customize, to_add)
data_customize_id <- data_customize_id %>% arrange(group,value)
data_customize_id$id <- seq(1, nrow(data_customize_id))

# Add labels
label_data2 <- data_customize_id
number_of_bar <- nrow(label_data2)
angle <- 90 - 360 * (label_data2$id-0.5) /number_of_bar    
label_data2$hjust <- ifelse( angle < -90, 1, 0)
label_data2$angle <- ifelse(angle < -90, angle+180, angle)

# Plot
data_customize_id$id <- as.factor(data_customize_id$id)
p <- ggplot(data_customize_id, aes(x=id, y=value, fill=group)) +       
  geom_bar(stat="identity", alpha=0.5) +
  ylim(-100,120) +
  theme_minimal() +
  theme(
    legend.position = "none",
    axis.text = element_blank(),
    axis.title = element_blank(),
    panel.grid = element_blank(),
    plot.margin = unit(rep(-1,4), "cm") 
  ) +
  coord_polar() + 
  geom_text(data=label_data2, 
            aes(x=id, y=value+10, label=individual, hjust=hjust), 
            color="black", fontface="bold",alpha=0.6, size=2.5, 
            angle= label_data2$angle, inherit.aes = FALSE )

p