# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(ConsensusClusterPlus)
library(corrplot)
library(ggplot2)
library(dplyr)
library(reshape2)

Sys.setenv(LANGUAGE = "en") #显示英文报错信息 #Display English error messages
options(stringsAsFactors = FALSE) #禁止chr转成factor #Disable conversion of chr to factor

#下载输入文件
# Download the input file
#download.file("https://ars.els-cdn.com/content/image/1-s2.0-S1074761318301213-mmc2.xlsx","mmc2.xlsx")

#读入输入文件
# Read the input file
data <- read.csv(file = "data/001-mmc2.csv.gz", sep = ",", header = T, stringsAsFactors = T)
dim(data)
# 过滤50%缺失值的
# Filter 50% missing values
# data2 <- data[apply(data, 1, function(x){sum(is.na(x)) < length(x)/2}),]
data2 <- data[apply(data, 1, function(x){sum(is.na(x)) < ncol(data)/2}),]
my_data <- na.omit(data2)
dim(my_data)

data2 <- my_data[,-c(1,2,3,4)]
dim(data2)
data2 <- as.matrix(data2)
##生成聚类矩阵，并保存至setp01文件夹内
## Generate the clustering matrix and save it to the setp01 folder
res <- ConsensusClusterPlus(data2, maxK = 6, reps = 1000, 
                            pItem = 0.8, pFeature = 1, title="step01",
                            clusterAlg = 'hc', distance="spearman", seed=123456,
                            plot="pdf", #或"png"
                            corUse="pairwise.complete.obs",writeTable=T)

genset_barcode <- function (data, gennset,
                            scale_col_low = "#053061", scale_col_mid = "white",
                            scale_col_high = "#67001f", 
                            scale_col_na = "grey50",
                            scale_name = NULL, 
                            scale_breaks = 5, 
                            scale_digits = 1,
                            x_breaks = waiver())
  {
  ggplot(data, aes_string("TCGA.Participant.Barcode", 1, fill = gennset)) +
    geom_tile() + 
    facet_wrap(.~Immune.Subtype, nrow = 6) + #用分面把6个cluster画一起 # Use faceting to plot the six clusters together. 
    scale_x_continuous(expand = c(0, 0)) +
    scale_y_continuous(expand = c(0,0)) + 
    scale_fill_gradient2(low = scale_col_low, 
                         mid = scale_col_mid, 
                         high = scale_col_high, 
                         na.value = scale_col_na,
                         midpoint = mean(data[[gennset]], na.rm = TRUE), 
                         name = scale_name,
                         breaks = function(x) seq(x[1], x[2], 
                                                  length.out = scale_breaks),
                         labels = function(x) formatC(x, format = "f",
                                                      digits = scale_digits)) + 
    labs(colour = "geneset scores") +
    theme_void() +
    coord_flip() + #坐标轴互换 #coordinate axis swap 
    
    #图例 #legend 
    theme(legend.title.align = 1,
          legend.position = 'top',
          legend.direction = "horizontal")
}

my_data$IFN.gamma.Response <- as.numeric(as.character(my_data[,'IFN.gamma.Response']))
my_data$TCGA.Participant.Barcode <- as.numeric(as.factor(as.character(my_data[,'TCGA.Participant.Barcode'])))
#View(my_data)

# 用自定义函数画图
# Draw a picture using a custom function
genset_barcode(my_data,"IFN.gamma.Response")
ggsave("step02/IFN.gamma.Response.pdf", width = 2, height = 8)

genset_barcode(my_data,"TGF.beta.Response")
ggsave("step02/TGF.beta.Response.pdf", width = 2, height = 8)

genset_barcode(my_data,"Macrophages")
ggsave("step02/Macrophages.pdf", width = 2, height = 8)

genset_barcode(my_data,"Lymphocytes")
ggsave("step02/Lymphocytes.pdf", width = 2, height = 8)

genset_barcode(my_data,"Wound.Healing")
ggsave("step02/Wound.Healing.pdf", width = 2, height = 8)