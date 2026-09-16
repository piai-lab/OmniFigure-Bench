# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| warning: false

# Generate simulated data
df <- data.frame(segment = c("Patient1", "Patient2", "Patient3","Patient4"),
                 "Macrophage" = c(2400	,1200,	600	,250),
                 "Epithelial" = c(1000	,900,	600,	250),
                 "T cells" = c(400,	600	,400,	250),
                 "B cells" = c(200,	300	,400,	250))

melt_df<-melt(df,id="segment")
# Convert numbers to percentages
segpct<-rowSums(df[,2:ncol(df)])
for (i in 1:nrow(df)){
  for (j in 2:ncol(df)){
    df[i,j]<-df[i,j]/segpct[i]*100  
  }
}

segpct<-segpct/sum(segpct)*100
df$xmax <- cumsum(segpct)
df$xmin <- (df$xmax - segpct)

dfm <- melt(df, id = c("segment", "xmin", "xmax"),value.name="percentage")
colnames(dfm)[ncol(dfm)]<-"percentage"

# The ddply() function uses a custom statistical function to group and calculate data.frame
dfm1 <- ddply(dfm, .(segment), transform, ymax = cumsum(percentage))
dfm1 <- ddply(dfm1, .(segment), transform,ymin = ymax - percentage)
dfm1$xtext <- with(dfm1, xmin + (xmax - xmin)/2)
dfm1$ytext <- with(dfm1, ymin + (ymax - ymin)/2)

# join() function, connects two tables data.frame
dfm2<-join(melt_df, dfm1, by = c("segment", "variable"), type = "left", match = "all")

# View the final merged dataset
head(dfm2)

#| label: fig-1.2basicplot
#| fig-cap: "Further beautification"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 8
#| fig-height: 8

# Further beautification
# Data reprocessing
dfm1 <- ddply(dfm, .(segment), transform, ymax = cumsum(percentage))
dfm1 <- ddply(dfm1, .(segment), transform, ymin = ymax - percentage)

# Create Interval
spacing <- 1
dfm1$ymin <- dfm1$ymin + spacing * (as.numeric(factor(dfm1$variable)) - 1)
dfm1$ymax <- dfm1$ymax + spacing * (as.numeric(factor(dfm1$variable)) - 1)

# Calculate text display position
dfm1$xtext <- with(dfm1, xmin + (xmax - xmin) / 2)
dfm1$ytext <- with(dfm1, ymin + (ymax - ymin) / 2)

# Joining Data Frames
dfm2 <- join(melt_df, dfm1, by = c("segment", "variable"), type = "left", match = "all")


dfm2 <- read.csv(gzfile("data/001-dfm2.gz"), check.names=FALSE)

p2 <- ggplot() +
  geom_rect(aes(ymin = ymin, ymax = ymax, 
                xmin = xmin + 5 * (as.numeric(factor(segment)) - 1),
                xmax = xmax + 5 * (as.numeric(factor(segment)) - 1), 
                fill = variable),
            dfm2, colour = "black") +
  geom_text(aes(x = xtext + 5 * (as.numeric(factor(segment)) - 1),
                y = ytext, label = value),
            dfm2, size = 4) +
  geom_text(aes(x = xtext + 5 * (as.numeric(factor(segment)) - 1),
                y = max(dfm1$ymax) + spacing * 2,
                label = paste(segment)),
            dfm2, size = 4) +
  geom_text(aes(x = 116, y = seq(12.5, 100, 25) + spacing * 0.5, 
                label = c("Macrophage", "Epithelial", "T cells", "B cells")), 
            size = 4, hjust = 0) +
  scale_x_continuous(breaks = NULL, limits = c(0, 110 + 5 * 3), expand = c(0, 0)) +  # Remove the horizontal axis
  scale_y_continuous(breaks = NULL, limits = c(0, max(dfm1$ymax) + spacing * 3), expand = c(0, 0)) +  # Remove the vertical coordinate
  theme(panel.background = element_rect(fill = "white", colour = NA),
        panel.grid.major = element_blank(),  # Remove the grid
        panel.grid.minor = element_blank(),
        text = element_text(size = 15),
        legend.position = "none",
        axis.title.x = element_blank(),  # Remove the x-axis title
        axis.title.y = element_blank(),  # Remove the y-axis title
        axis.ticks = element_blank())  # Remove axis scale

p2