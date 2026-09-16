# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(reshape2)
library(RColorBrewer)

Sys.setenv(LANGUAGE = "en") #显示英文报错信息  #Display English error message
options(stringsAsFactors = FALSE) #禁止chr转成factor #Disable chr conversion to factor

# 左上角的数据
# Data in the upper left corner
up <- read.table("data/001-easy_input_amp.txt.gz",sep = "\t",row.names = NULL,check.names = F,stringsAsFactors = F,header = T)
up[1:3, 1:3]

# 右下角的数据
# Data in the lower right corner
dn <- read.table("data/002-easy_input_del.txt.gz",sep = "\t",row.names = NULL,check.names = F,stringsAsFactors = F,header = T)
dn[1:3, 1:3]

# 检验两个矩阵是否一致
# Check if the two matrices are consistent
identical(dim(up),dim(dn))

### 设置颜色 ###
### Set the color ###
red  <- "#AB221F"
blue <- "#3878C1"
nake <- "#FFFADD"

# 行名
# row name
gene.level <- as.character(up[,1]) 
# 列名
# column name
cancer.level <- as.character(colnames(up)[-1])

# 把行转为列
#Convert rows to columns
up.long <- setNames(melt(up), c('Gene', 'Cancer', 'Frequency'))
up.long$Categrory <- "UP"
head(up.long)
dn.long <- setNames(melt(dn), c('Gene', 'Cancer', 'Frequency'))
dn.long$Categrory <- "DN"
head(dn.long)

# generate color for up and dn seperately
# 坐上角颜色
# Upper left corner color
up.long$range <- cut(up.long$Frequency, 
                     breaks = seq(floor(min(up.long$Frequency)),
                                  ceiling(max(up.long$Frequency)),0.01)) # 分割富集得分，步长为0.01（如果希望颜色更加细腻可以步长缩短，但是没有必要）
# Segment enrichment score, step size is 0.01 (if you want the color to be more delicate, you can shorten the step size, but it is not necessary)
rangeMat1 <- levels(up.long$range) # 提出分割区间 # Propose segmentation intervals
rbPal1 <- colorRampPalette(colors = c(nake,red)) # 产生和例文一致的颜色区间函数
# Generate color interval function consistent with the example text
col.vec1 <- rbPal1(length(rangeMat1)); names(col.vec1) <- rangeMat1 # 产生配对的颜色向量
# Generate paired color vectors
up.long$color <- col.vec1[as.character(up.long$range)] # 匹配每个区间对应的颜色
# Match the color corresponding to each interval
head(up.long)

# 右下角颜色
# Bottom right corner color
dn.long$range <- cut(dn.long$Frequency, breaks = seq(floor(min(dn.long$Frequency)),ceiling(max(dn.long$Frequency)),0.01)) 
rangeMat2 <- levels(dn.long$range)
rbPal2 <- colorRampPalette(colors = c(nake,blue))
col.vec2 <- rbPal2(length(rangeMat2)); names(col.vec2) <- rangeMat2
dn.long$color <- col.vec2[as.character(dn.long$range)]

# combine up and dn cells
heatmat <- rbind.data.frame(up.long,dn.long) # 汇总热图矩阵 # Summarize the heatmap matrix
head(heatmat)
tail(heatmat)

pdf("Diagonally cut heat map.pdf",width = 8,height = 6)
layout(matrix(c(rep(rep(c(1,2),c(1,length(cancer.level))),length(gene.level)),
                rep(3,11),rep(4,6),rep(5,6),rep(6,11),
                rep(3,11),rep(4,6),rep(5,6),rep(6,11)),
              byrow = T,nrow = length(gene.level)+2))

#------------------------#
# 画布区域1：左侧柱状注释#
#------------------------#
#------------------------#
# Canvas area 1: left column annotation#
#------------------------#

#如果不画左侧分类，就不运行这段，直接跳到“画布区域2：主要热图区域”
#If you don't draw the left classification, don't run this section, jump directly to "Canvas area 2: main heat map area"
par(bty="n", mgp = c(2,0.5,0),mar = c(4.1,0.1,2.1,0.1),tcl=-.25,xpd = T) # 和热图保持一致，但左右间隔变小
# Same as the heat map, but with smaller left and right intervals
b <- barplot(matrix(c(2,7,11)), # 堆叠柱状图，这里对应三种m6A regulator分类，实际应用时根据自己的分类数量决定
# Stacked bar chart, here corresponds to three m6A regulator classifications, in actual application, it depends on the number of your own classifications
             col = c("#5AC9FA","#FAC67A","#51B743"), # 柱子颜色  # Column color
             border = NA, ylim = c(0,length(gene.level)),
             xaxs="i", yaxs="i", # 取消坐标轴与实际画图区域的间隙
# Cancel the gap between the coordinate axis and the actual drawing area
             yaxt = "n")
# 添加块名，实际应用时根据自己的分类数量调整
# Add block name, in actual application, adjust according to the number of your own classifications
text(b,2/2,"E",cex = 2) 
text(b,2+7/2,"W",cex = 2)
text(b,2+7+11/2,"R",cex = 2)

#-------------------------#
# 画布区域2：主要热图区域 #
#-------------------------#
#-------------------------#
# Canvas area 2: main heat map area #
#--------------------------#

par(bty="n", mgp = c(2,0.5,0), mar = c(4.1,0.1,2.1,6.1),tcl=-.25,xpd = T)
x=as.numeric(factor(heatmat$Cancer,levels = cancer.level))
y=as.numeric(factor(heatmat$Gene,levels = gene.level))

# 创建空白画布
# Create a blank canvas
plot(1,
     xlim=c(1,length(unique(x))+1),
     ylim=c(1,length(unique(y))+1),
     xaxs="i", yaxs="i",
     xaxt="n",yaxt="n",
     type="n",bty="n",
     xlab="",ylab="",
     main = "Copy number variation across cancer types")
# 填充颜色
# fill color
for(i in 1:nrow(heatmat)) {
  if(heatmat$Categrory[i]=="UP") polygon(x[i]+c(0,1,1),y[i]+c(0,0,1),col=heatmat$color[i]) # 填充上三角 # Fill the upper triangle
  if(heatmat$Categrory[i]=="DN") polygon(x[i]+c(0,1,0),y[i]+c(0,1,1),col=heatmat$color[i]) # 填充下三角 # Fill the lower triangle
}
# 基因名和癌症名
# Gene name and cancer name
axis(1,at = sort(unique(x)) + 0.5,labels = cancer.level,lty = 0,las = 2) # 添加x轴坐标并垂直
# Add x-axis coordinates and vertical
axis(4,at = sort(unique(y)) + 0.5,labels = gene.level,lty = 0,las = 1) # 添加y轴坐标并水平
# Add y-axis coordinates and horizontal
mtext("Cancer types",side = 1,line = 3) # 在大约第三行的位置补x轴名称
# Fill in the x-axis name at about the third line

#---------------#
# 画布区域3：空 #
#---------------#
#---------------#
# Canvas area 3: empty #
#---------------#

par(mar=c(0,0,0,0),xpd = T)
plot(0,0,
     col = "white", # 点设置为白色 # Set the point to white
     xlab = "",xaxt = "n", # 不显示x坐标轴 # Do not display the x-axis
     ylab = "",yaxt = "n") # 不显示y坐标轴 # Do not display the y-axis

#---------------------#
# 画布区域4：Gain图例 #
#---------------------#
#---------------------#
# Canvas area 4: Gain legend #
#---------------------#

#当样品数量增加或减少时，需要自己尝试调整图例的位置
# When the number of samples increases or decreases, you need to try to adjust the position of the legend yourself
par(mar=c(3.1,0,0,0),xpd = T) #图例的位置，四个数字分别对应bottom, left, top, right
# The position of the legend, the four numbers correspond to bottom, left, top, right
barplot(rep(1,length(col.vec1)),border = "NA", space = 0, # 生成条形图图例 
# Generate a bar chart legend
        ylab="",
        xlab="",
        xlim=c(1,length(col.vec1)),
        axes = F, col=col.vec1) # 颜色区间 # Color range
text(par("usr")[1]+10,par("usr")[3]-0.5,"0", adj=0.55,cex = 1.2) # 富集得分-0.5 
# Enrichment score -0.5
text(length(col.vec1)/2,par("usr")[3]-0.5,"Gain", adj=0.55,cex = 1.2) # 富集得分0
# Enrichment score 0
text(par("usr")[2]-10,par("usr")[3]-0.5,"0.9", adj=0.55,cex = 1.2) # 富集得分0.5
# Enrichment score 0.5

#---------------------#
# 画布区域5：Loss图例 #
#---------------------#

par(mar=c(3.1,0,0,0),xpd = T)
barplot(rep(1,length(col.vec2)),border = "NA", space = 0, # 生成条形图图例
# Generate a bar chart legend
        ylab="",
        xlab="",
        xlim=c(1,length(col.vec2)),
        axes = F, col=col.vec2) # 颜色区间 # Color range
text(par("usr")[1]+10,par("usr")[3]-0.5,"0", adj=0.55,cex = 1.2) # 富集得分-0.5
# Enrichment score -0.5
text(length(col.vec2)/2,par("usr")[3]-0.5,"Loss", adj=0.55,cex = 1.2) # 富集得分0
# Enrichment score 0
text(par("usr")[2]-10,par("usr")[3]-0.5,"0.9", adj=0.55,cex = 1.2) # 富集得分0.5
# Enrichment score 0.5

#---------------#
# 画布区域6：空 #
#---------------#
#---------------#
# Canvas area 6: empty #
#---------------#

par(mar=c(0,0,0,0),xpd = T)
plot(0,0,
     col = "white", # 点设置为白色 # Set the point to white
     xlab = "",xaxt = "n", # 不显示x坐标轴 # Do not display the x-axis
     ylab = "",yaxt = "n") # 不显示y坐标轴 # Do not display the y-axis

# 关闭图像句柄
# Close the image handle
invisible(dev.off())