# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load iris dataset
iris <- read.csv(gzfile("data/001-iris.gz"), check.names=FALSE)

# Load the TCGA-LIHC gene expression dataset from a processed CSV file  
TCGA_gene_expression <- read.csv("data/002-TCGA-LIHC.star_fpkm_processed.csv.gz")

# Load the TCGA-LIHC clinical info dataset
TCGA_clinic <- read.csv("data/003-TCGA.LIHC.clinicalMatrix.csv.gz") %>%
  mutate(T = as.factor(T))

#Prepare Statistics data
data_summary <- function(data, varname, groupnames) {
  summary_func <- function(x, col) {
    c(mean = mean(x[[col]], na.rm = TRUE),
      sd = sd(x[[col]], na.rm = TRUE))
  }
  data_sum <- ddply(data, groupnames, .fun = summary_func, varname)
  
  data_sum <- rename_with(data_sum, ~ varname, "mean")
  
  return(data_sum)
}
iris_sum <- data_summary(iris, varname="Sepal.Length", groupnames="Species")
TCGA_gene_sum <- data_summary(TCGA_gene_expression, varname="gene_expression", groupnames="sample")

#| label: fig-BasicBee
#| fig-cap: "Basic Beeswarm"
#| out.width: "95%"
#| warning: false

p1 <- beeswarm(iris$Sepal.Length)

#| label: fig-BasicBee2
#| fig-cap: "Basic Beeswarm"
#| out.width: "95%"
#| warning: false

TCGA_gene_expression_RAB4B <- subset(TCGA_gene_expression, sample == "RAB4B")
p1_2 <- beeswarm(TCGA_gene_expression_RAB4B$gene_expression)

#| label: fig-Flip
#| fig-cap: "Flipping the Beeswarm"
#| out.width: "95%"
#| warning: false

p2 <- beeswarm(TCGA_clinic$OS.time, horizontal=TRUE)

#| label: fig-Features
#| fig-cap: "Basic Features"
#| fig.width: 8
#| fig.heright: 2
#| out.width: "95%"
#| warning: false

p3_1 <- beeswarm(iris$Sepal.Length,col= "blue",pch=16,
         cex=1.5,method="center" )

#| label: fig-Features2
#| fig-cap: "Basic Features"
#| fig.width: 8
#| fig.heright: 2
#| out.width: "95%"
#| warning: false

p3_2 <- beeswarm(TCGA_clinic$OS.time,col= "blue",pch=16,
         cex=1.5,method="center" )

#| label: fig-grouping
#| fig-cap: "grouping"
#| out.width: "95%"
#| warning: false

p4_1 <- beeswarm( Sepal.Length ~ Species, data=iris, 
         col=c("orange", "lightblue", "magenta"), pch =19)

#| label: fig-grouping2
#| fig-cap: "grouping"
#| out.width: "95%"
#| warning: false

p4_2 <- beeswarm(OS.time ~ T, data=TCGA_clinic, 
         col=c("orange", "lightblue", "magenta"), pch =19)

#| label: fig-CustomPositionBehavior
#| fig-cap: "Custom Position Behavior"
#| out.width: "95%"
#| warning: false

p5_1 <- beeswarm( Sepal.Length ~ Species, data=iris,
         col=c("orange", "lightblue", "magenta"), pch =19,corral ="gutter")

#| label: fig-CustomPositionBehavior2
#| fig-cap: "Custom Position Behavior"
#| out.width: "95%"
#| warning: false

p5_2 <- beeswarm( OS.time ~ T, data=TCGA_clinic, 
         col=c("orange", "lightblue", "magenta"), pch =15,corral = "gutter")

#| label: fig-Basicggbeeswarm
#| fig-cap: "Basic Beeswarm"
#| out.width: "95%"
#| warning: false

p6_1 <- ggplot(iris,aes(y=Sepal.Length,x='')) + 
  geom_beeswarm()
p6_1

#| label: fig-BasicggBee2
#| fig-cap: "Basic Beeswarm"
#| out.width: "95%"
#| warning: false

p6_2 <- ggplot(TCGA_clinic,aes(y=OS.time,x='')) + 
  geom_beeswarm()
p6_2

#| label: fig-ggFlip
#| fig-cap: "Flipping the Beeswarm"
#| out.width: "95%"
#| warning: false

p7_1 <- ggplot(iris,aes(x=Sepal.Length,y='')) +
  geom_beeswarm()
p7_1

#| label: fig-ggFlip2
#| fig-cap: "Flipping the Beeswarm"
#| out.width: "95%"
#| warning: false

p7_2 <- ggplot(TCGA_clinic,aes(x=OS.time,y='')) + 
  geom_beeswarm()
p7_2

#| label: fig-ggFeatures
#| fig-cap: "Changing Basic Features"
#| out.width: "95%"
#| warning: false

p8_1 <- ggplot(iris,aes(y=Sepal.Length,x='')) +  
  geom_beeswarm(color='blue') +    
  theme_minimal()
p8_1

#| label: fig-ggFeatures2
#| fig-cap: "Changing Basic Features"
#| out.width: "95%"
#| warning: false

p8_2 <- ggplot(TCGA_clinic,aes(y=OS.time,x='')) + 
  geom_beeswarm(color='blue') +    
  theme_minimal()
p8_2

#| label: fig-PositionOfPoint
#| fig-cap: "Changing the Position of Points"
#| out.width: "95%"
#| warning: false

p9_1 <- ggplot(iris,aes(y=Sepal.Length,x='')) +
   geom_beeswarm(method='center')
p9_1

#| label: fig-ColorPoints
#| fig-cap: "Customizing the Color of Points"
#| out.width: "95%"
#| warning: false

p10_1 <- ggplot(TCGA_clinic,aes(x=T, y=OS.time, colour=T)) +
  geom_beeswarm() + 
  scale_color_manual(values=c("#999999", "#E69F00", "#56B4E9","blue")) +  
  theme_minimal()
p10_1

#| label: fig-ggGrouping
#| fig-cap: "Grouping"
#| out.width: "95%"
#| warning: false

p11_1 <- ggplot()+
  geom_bar(iris_sum,
           mapping=aes(x=Species,y=Sepal.Length,fill=Species),
           stat="identity",width=.6,
           alpha=0.5,position=position_dodge())+
  geom_errorbar(iris_sum,
                mapping=aes(x=Species,y=Sepal.Length,
                            ymin=Sepal.Length-sd,
                            ymax=Sepal.Length+sd),
                width=.4,position=position_dodge(.8))+
  geom_beeswarm(iris,
                mapping=aes(x=Species,y=Sepal.Length,fill=Species),
                shape=21,color='black',size=3.5,cex=1.2,stroke=0.6)+
  geom_signif(iris,
              mapping=aes(x=Species,y=Sepal.Length),
              comparisons=list(c("setosa","versicolor"),c("setosa","virginica")),
              test="t.test",step_increase=0.2,tip_length=0,textsize=6,size=1,
              map_signif_level=T)
p11_1


#| label: fig-ggGrouping2
#| fig-cap: "Grouping"
#| out.width: "95%"
#| warning: false

p11_2 <- ggplot()+
  geom_bar(TCGA_gene_sum,
           mapping=aes(x=sample,y=gene_expression,fill=sample),
           stat="identity",width=.6,alpha=0.5,position=position_dodge())+
 geom_errorbar(TCGA_gene_sum,
               mapping=aes(x=sample,y=gene_expression,
                           ymin=gene_expression-sd,ymax=gene_expression+sd),
                          width=.4,position=position_dodge(.8))+
 geom_beeswarm(TCGA_gene_expression,
               mapping=aes(x=sample,y=gene_expression,fill=sample),
               shape=21,color='black',size=3.5,cex=1.2,stroke=0.6)+
  geom_signif(TCGA_gene_expression,
              mapping=aes(x=sample,y=gene_expression),
              comparisons=list(c("RAB4B","TIGAR"),c("RAB4B","RNF44"),c("TIGAR","RNF44")),
              test="t.test",step_increase=0.2, tip_length=0,textsize=6,
              size=1,map_signif_level=T)
p11_2