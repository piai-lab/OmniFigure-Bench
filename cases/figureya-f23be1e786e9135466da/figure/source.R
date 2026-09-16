# Standard inputs materialized by OmniFigure Corpus 1.13.0.
source("install_dependencies.R")
library(ComplexHeatmap) # 画相关性矩阵 Draw correlation matrix
Sys.setenv(LANGUAGE = "en") #显示英文报错信息 #Display English error messages
options(stringsAsFactors = FALSE) #禁止chr转成factor #Disable conversion of chr to factor

KICHR <- read.csv("data/001-easy_input1_R.csv.gz", row.names = 1)
KICHR[1:3,1:3]
KICHP <- read.csv("data/002-easy_input1_P.csv.gz", row.names = 1)
KICHP[1:3,1:3]
KIRCR <- read.csv("data/003-easy_input2_R.csv.gz", row.names = 1)
KIRCP <- read.csv("data/004-easy_input2_P.csv.gz", row.names = 1)

## 合并相关系数的数据
## Merge correlation coefficient data
datR <- KICHR
for(i in 1:nrow(datR)){
    datR[i,1:i] <- KIRCR[i,1:i]
}
datR[1:3,1:3]

## 合并P值的数据
## Merge P value data
datP <- KICHP
for (i in 1:nrow(datP)) {
    datP[i,1:i] <- KIRCP[i,1:i]
}
datP[1:3,1:3]

# P>= 0.05时，把相关系数设为NA
datR[datP > 0.05] <- NA

## 定义左右两个不同相关系数图的颜色
## Define the colors for the left and right correlation coefficient plots.

# 定义右上部分图形的颜色
# Define the color for the upper right plot.
colCorRight <-  circlize::colorRamp2(c(-1, 0, 1), c("green", "white", "#ef3b2c"))

# 定义左上部分图形的颜色
# Define the color for the upper left plot.
colCorLeft <- circlize::colorRamp2(c(-1, 0, 1), c("yellow", "white", "#762a83"))

## 绘制基本图形
## Draw the basic graph.
p1 <- Heatmap(datR, rect_gp = gpar(type = "none"), 
              show_heatmap_legend = F,
              cell_fun = function(j, i, x, y, width, height, fill) {
                grid.rect(x = x, y = y, width = width, height = height,
                          gp = gpar(col = "grey", fill = NA))
                if(i == j) {
                  grid.circle(x = x, y = y, r = 0.5 * min(unit.c(width, height)), gp = gpar(fill = "grey", col = NA))
                  }else if(i > j) {
                    grid.circle(x = x, y = y, r = abs(datR[i, j])/2 * min(unit.c(width, height)), 
                                gp = gpar(fill = colCorLeft(datR[i, j]), col = NA))
                    } else {
                      grid.circle(x = x, y = y, r = abs(datR[i, j])/2 * min(unit.c(width, height)), 
                                  gp = gpar(fill = colCorRight(datR[i, j]), col = NA))
                      }
                },
              cluster_rows = FALSE, cluster_columns = FALSE,
              show_row_names = T, show_column_names = T, 
              row_names_side = "right", 
              row_names_rot = 45,
              row_names_gp = gpar(fontsize = 8),
              column_names_gp = gpar(fontsize = 8)
              )
p1

## 绘制两个不同不同相关的图例
## Draw two legends for different correlations
lgdRight <- Legend(col_fun = colCorRight, title = "KICH", 
                   direction = "horizontal")
lgdLeft <- Legend(col_fun = colCorLeft, title = "KIRC", 
                  direction = "horizontal")
pd = list(lgdRight, lgdLeft)

## 最后出图
## Draw the final plot
pdf("DouleCorPlot.pdf", width = 5, height = 5.5)
draw(p1, annotation_legend_list = pd,
     annotation_legend_side = "top")
dev.off()