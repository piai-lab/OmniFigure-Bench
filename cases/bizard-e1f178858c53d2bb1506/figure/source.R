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

#| label: fig-Addgroupgap
#| fig-cap: "Add gaps between groups"
#| out.width: "95%"
#| warning: false

iris_id <- iris[order(iris$Species),]
iris_id$new_column <- 1:nrow(iris_id)
# Add gaps
empty_bar <- 4
to_add <- data.frame( matrix(NA, empty_bar*nlevels(iris_id$Species), ncol(iris_id)) )

colnames(to_add) <- colnames(iris_id)
to_add$Species <- rep(levels(iris_id$Species), each=empty_bar)
iris_id <- rbind(iris_id, to_add)
iris_id <- iris_id %>% arrange(Species)
iris_id$new_column <- seq(1, nrow(iris_id))
# Plot
iris_id$new_column<-as.factor(iris_id$new_column)
p <- ggplot(iris_id, aes(x = new_column, y = Sepal.Length,fill = Species)) +
  geom_bar(stat = "identity") +
  ylim(-20,10) +
  coord_polar(start = 0) +
  theme_minimal() +
  theme(
    axis.text = element_blank (),
    axis.title = element_blank(),
    panel.grid = element_blank (),
    plot.margin = unit(rep(-1,4), "cm")  )+   
  labs(fill = "Species", y = "Sepal.Length", x = NULL) +
  theme(legend.title = element_blank()) 

p