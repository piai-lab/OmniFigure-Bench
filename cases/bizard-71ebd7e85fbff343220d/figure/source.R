# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")
flea <- read.csv(gzfile("data/001-flea.gz"), check.names=FALSE)
data_flea <- flea
mtcars <- read.csv(gzfile("data/002-mtcars.gz"), check.names=FALSE)
data_mtcars <- mtcars
tips <- read.csv(gzfile("data/003-tips.gz"), check.names=FALSE)
data_tips <- tips

ggpairs(data_flea, columns = 2:5)

ggpairs(data_flea, columns = 2:4, ggplot2::aes(colour=species,alpha=0.7)) 

ggpairs(data_tips[, c(1, 3, 4, 2)])

summary(data_tips)

# Changing the plotting type
ggpairs(
  data_tips[, c(1, 3, 4, 2)],
  upper = list(continuous = "density",
               combo = "box_no_facet"),
  lower = list(continuous = "points",
               combo = "dot_no_facet")
)

ggcorr(data_mtcars) # Draw a correlation coefficient heatmap, with Pearson as the default

corr <- cor(data_mtcars)
corrplot(corr)

corrplot(corr,method = "ellipse" ,#method, specify the visualization shape
         order = "AOE", #order, the sorting method of the correlation coefficients
         addCoef.col="black", # Specify the color of the correlation coefficients
         type="lower") # Specify the display part

res1 <-cor.mtest(data_mtcars, conf.level= .95)
corrplot(corr, method= "circle",
         p.mat= res1$p, sig.level= 0.01, # P-values greater than 0.01 are considered to have no statistical significance
         mar= c(1,1,1,1))

p.mat <- cor_pmat(data_mtcars)
head(p.mat[, 1:6])

ggcorrplot(corr, method = "square" )

ggcorrplot(corr, method = "circle" )