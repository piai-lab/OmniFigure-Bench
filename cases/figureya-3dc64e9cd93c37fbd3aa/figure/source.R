# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(RColorBrewer)
library(circlize)
library(gplots)
library(viridis)
library(oompaBase)
library(pheatmap)
library(ComplexHeatmap) 
Sys.setenv(LANGUAGE = "en") #显示英文报错信息 # error messages are displayed in English
options(stringsAsFactors = FALSE) #禁止chr转成factor # chr is not allowed to be converted to factor

standarize.fun <- function(indata=NULL, halfwidth=NULL, centerFlag=T, scaleFlag=T) {  
  outdata=t(scale(t(indata), center=centerFlag, scale=scaleFlag))
  if (!is.null(halfwidth)) {
    outdata[outdata>halfwidth]=halfwidth
    outdata[outdata<(-halfwidth)]= -halfwidth
  }
  return(outdata)
}

# 加载热图数据
# Load heatmap data
hmdat <- read.csv("data/001-easy_input.csv.gz",row.names = 1,check.names = F,stringsAsFactors = F,header = T)
# 或许你的数据行列与此相反，就这样转置一下
# Maybe your data rows and columns are the opposite, so transpose them like this
#hmdat <- t(hmdat)

# 加载分组
# Load grouping
risk <- read.csv("data/002-easy_input_group.csv.gz",row.names = 1,check.names = F,stringsAsFactors = F,header = T)
rownames(risk) <- paste0(rownames(risk),"-01")
dim(hmdat)
hmdat[1:3,1:3]
dim(risk)
head(risk)

# 从easy_input_type.csv读取分类信息
# Read classification information from easy_input_type.csv
type <- read.csv("data/003-easy_input_type.csv.gz", row.names = 1)
head(type)

# 取出共有样本更新数据
# Take out the common sample and update the data
comsam <- intersect(rownames(risk),rownames(hmdat))
hmdat <- hmdat[comsam,]
risk <- risk[comsam,,drop = F]
dim(hmdat)

# 拆分不同算法结果，获得类的名字
# Split the results of different algorithms to get the name of the class
#immMethod <- sapply(strsplit(colnames(hmdat),"_",fixed = T),"[",2) #用easy_input.csv列名里的算法信息 # Use the algorithm information in the easy_input.csv column name
immMethod <- type$Methods # 用easy_input_type.csv的算法那一列 # Use the easy_input_type.csv algorithm column

# 用pheatmap画图
# Draw with pheatmap

# 定义颜色
# Define colors
methods.col <- brewer.pal(n = length(unique(immMethod)),name = "Paired")

# 创建注释
# 列注释，位于热图顶端
# Create annotations
# Column annotations, located at the top of the heatmap
annCol <- data.frame(RiskScore = scale(risk$riskScore),
                     RiskType = risk$risk,
                     # 以上是risk score和risk type两种注释，可以按照这样的格式继续添加更多种类的注释信息，记得在下面的annColors里设置颜色 # The above are risk score and risk type annotations, you can continue to add more kinds of annotation information according to this format, remember to set the color in the following annColors
                     row.names = rownames(risk),
                     stringsAsFactors = F)

# 行注释，位于热图左侧
# row annotation, located on the left side of the heatmap
annRow <- data.frame(Methods = factor(immMethod,levels = unique(immMethod)),
                     row.names = colnames(hmdat),
                     stringsAsFactors = F)

# 为各注释信息设置颜色
# Set the color for each annotation message
annColors <- list(Methods = c("TIMER" = methods.col[1], #行注释的颜色 # The color of the row comment
                              "CIBERSORT" = methods.col[2],
                              "CIBERSORT-ABS" = methods.col[3],
                              "QUANTISEQ" = methods.col[4],
                              "MCPCOUNTER" = methods.col[5],
                              "XCELL" = methods.col[6],
                              "EPIC" = methods.col[7]),
                  # 下面是列注释的颜色，可依此设置更多注释的颜色
                  # The following is the color of the column annotation, you can set the color of more annotations accordingly
                  "RiskScore" = greenred(64), 
                  "RiskType" = c("high" = "red","low" = "blue"))

# 数据标准化
# Data standardization
indata <- t(hmdat)
indata <- indata[,colSums(indata) > 0] # 确保没有富集全为0的细胞 # Make sure there are no cells with an enrichment of all 0s
plotdata <- standarize.fun(indata,halfwidth = 2)

# 样本按risk score排序
# Samples are sorted by risk score
samorder <- rownames(risk[order(risk$riskScore),])

# pheatmap绘图
# pheatmap plotting
pheatmap::pheatmap(mat = as.matrix(plotdata[,samorder]), # 标准化后的数值矩阵 # Normalized numerical matrix
                   border_color = NA, # 无边框色 # There is no border color
                   color = bluered(64), # 热图颜色为红蓝 # The heatmap color is red and blue
                   cluster_rows = F, # 行不聚类 # Rows are not clustered
                   cluster_cols = F, # 列不聚类 # Columns are not clustered
                   show_rownames = T, # 显示行名 # Show the Rowname
                   show_colnames = F, # 不显示列名 # Column names are not displayed
                   annotation_col = annCol[samorder,,drop = F], # 列注释 # Column Annotation
                   annotation_row = annRow, # 行注释 # Rows comments
                   annotation_colors = annColors, # 注释颜色 # Annotation colors
                   gaps_col = table(annCol$RiskType)[2], # 列分割 # Column splitting
                   gaps_row = cumsum(table(annRow$Methods)), # 行分割 # Line splitting
                   cellwidth = 0.8, # 元素宽度 # Element width
                   cellheight = 10, # 元素高度 # Element height
                   filename = "immune heatmap by pheatmap.pdf")

# 最新版ComplexHeatmap好像有一些bug，使用里面的pheatmap函数会报错
# There seem to be some bugs in the latest version of ComplexHeatmap, and an error will be reported when using the pheatmap function in it
# 因此我们从脚本直接加载pheatmap函数
# So we load the pheatmap function directly from the script
source("pheatmap_translate.R") # 位于当前文件夹，出自ComplexHeatmap_2.7.9.tar.gz # Located in the current folder, from ComplexHeatmap_2.7.9.tar.gz

ht_opt$message = FALSE

# 创建注释
# Create annotations
annCol <- data.frame(RiskScore = scale(risk$riskScore),
                     RiskType = risk$risk,
                     row.names = rownames(risk),
                     stringsAsFactors = F)
annRow <- data.frame(row.names = colnames(hmdat),
                     Methods = factor(immMethod,levels = unique(immMethod)),
                     stringsAsFactors = F)

annColors <- list("RiskScore" = greenred(64),
                  "RiskType" = c("high" = "red","low" = "blue"))

# 数据标准化
# Data standardization
indata <- t(hmdat)
indata <- indata[,colSums(indata) > 0] # 确保没有富集全为0的细胞 # Make sure there are no cells with an enrichment of all 0s
plotdata <- standarize.fun(indata,halfwidth = 2)

# 样本按risk score排序
# Samples are sorted by risk score
samorder <- rownames(risk[order(risk$riskScore),])

# 拆分各算法的结果
# Split the results of each algorithm
plotdata1 <- plotdata[rownames(annRow[which(annRow$Methods == "TIMER"),,drop = F]),]
plotdata2 <- plotdata[rownames(annRow[which(annRow$Methods == "CIBERSORT"),,drop = F]),]
plotdata3 <- plotdata[rownames(annRow[which(annRow$Methods == "CIBERSORT-ABS"),,drop = F]),]
plotdata4 <- plotdata[rownames(annRow[which(annRow$Methods == "QUANTISEQ"),,drop = F]),]
plotdata5 <- plotdata[rownames(annRow[which(annRow$Methods == "MCPCOUNTER"),,drop = F]),]
plotdata6 <- plotdata[rownames(annRow[which(annRow$Methods == "XCELL"),,drop = F]),]
plotdata7 <- plotdata[rownames(annRow[which(annRow$Methods == "EPIC"),,drop = F]),]

# 分别画7次热图（参数基本同pheatmap里的pheatmap）
# Draw 7 heat maps separately (the parameters are basically the same as the pheatmap in the pheatmap)
hm1 <- pheatmap(mat = as.matrix(plotdata1[,samorder]),
                                border_color = NA,
                                #color = bluered(64), 
                                cluster_rows = F,
                                cluster_cols = F,
                                show_rownames = T,
                                show_colnames = F,
                                annotation_col = annCol[samorder,,drop = F],
                                annotation_colors = annColors,
                                cellwidth = 0.8,
                                cellheight = 10,
                                gaps_col = table(annCol$RiskType)[2],
                                name = "TIMER") # 为子热图的图例命名 # Name the legend of the subheatmap

hm2 <- pheatmap(mat = as.matrix(plotdata2[,samorder]),
                                border_color = NA,
                                color = greenred(64), 
                                cluster_rows = F,
                                cluster_cols = F,
                                show_rownames = T,
                                show_colnames = F,
                                cellwidth = 0.8,
                                cellheight = 10,
                                gaps_col = table(annCol$RiskType)[2],
                                name = "CIBERSORT")

hm3 <- pheatmap(mat = as.matrix(plotdata3[,samorder]),
                                border_color = NA,
                                color = blueyellow(64), 
                                cluster_rows = F,
                                cluster_cols = F,
                                show_rownames = T,
                                show_colnames = F,
                                cellwidth = 0.8,
                                cellheight = 10,
                                gaps_col = table(annCol$RiskType)[2],
                                name = "CIBERSORT-ABS")

hm4 <- pheatmap(mat = as.matrix(plotdata4[,samorder]),
                                border_color = NA,
                                color = bluered(64), 
                                cluster_rows = F,
                                cluster_cols = F,
                                show_rownames = T,
                                show_colnames = F,
                                cellwidth = 0.8,
                                cellheight = 10,
                                gaps_col = table(annCol$RiskType)[2],
                                name = "QUANTISEQ")

hm5 <- pheatmap(mat = as.matrix(plotdata5[,samorder]),
                                border_color = NA,
                                color = inferno(64), 
                                cluster_rows = F,
                                cluster_cols = F,
                                show_rownames = T,
                                show_colnames = F,
                                cellwidth = 0.8,
                                cellheight = 10,
                                gaps_col = table(annCol$RiskType)[2],
                                name = "MCPCOUNTER")

hm6 <- pheatmap(mat = as.matrix(plotdata6[,samorder]),
                                border_color = NA,
                                color = viridis(64), 
                                cluster_rows = F,
                                cluster_cols = F,
                                show_rownames = T,
                                show_colnames = F,
                                cellwidth = 0.8,
                                cellheight = 10,
                                gaps_col = table(annCol$RiskType)[2],
                                name = "XCELL")

hm7 <- pheatmap(mat = as.matrix(plotdata7[,samorder]),
                                border_color = NA,
                                color = magma(64), 
                                cluster_rows = F,
                                cluster_cols = F,
                                show_rownames = T,
                                show_colnames = F,
                                cellwidth = 0.8,
                                cellheight = 10,
                                gaps_col = table(annCol$RiskType)[2],
                                name = "EPIC")

pdf("immune heatmap by ComplexHeatmap.pdf", width = 10,height = 20) # 保存前请注意RGUI里不能有任何显示的图像，否则不会pdf打不开 # Please note that there can be no displayed images in RGUI before saving, otherwise you will not be able to open the pdf
draw(hm1 %v% hm2 %v% hm3 %v% hm4 %v% hm5 %v% hm6 %v% hm7, # 垂直连接子热图 # Vertically connected with subheatmaps
     heatmap_legend_side = "bottom", # 热图注释放底部 # Heatmap note release bottom
     annotation_legend_side = "bottom") # 顶部注释放底部 # Top Note releases bottom
invisible(dev.off())