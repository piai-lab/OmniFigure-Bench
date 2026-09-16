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

#| label: fig-2.1vcd
#| fig-cap: "vcd package"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 8
#| fig-height: 8

# Create a table
table <- xtabs(value ~variable+segment, melt_df)

# plot
p3 <- mosaic(~segment+variable,table,shade=TRUE,legend=TRUE,color=TRUE)

#| label: fig-2.2graphics
#| fig-cap: "graphics package"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 8
#| fig-height: 8

p4 <- mosaicplot( ~segment+variable,table, color = wes_palette("FrenchDispatch"),main = '')

dfm2 <- read.csv(gzfile("data/001-dfm2.gz"), check.names=FALSE)
