# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
library(vegan)        #用于计算距离矩阵 # Used to calculate the distance matrix
library(ape)          #做PCoA # PCoA
library(RColorBrewer) #配色 # Color matching
library(usedist)      #PERMANOVA test时处理距离矩阵 # Handle distance matrices when doing PERMANOVA test
Sys.setenv(LANGUAGE = "en") #显示英文报错信息 # error messages are displayed in English
options(stringsAsFactors = FALSE) #禁止chr转成factor # chr is not allowed to be converted to factor

# 读取表达矩阵
# Read the expression matrix
expr <- read.table("data/001-easy_input_expr.txt.gz",sep = "\t",row.names = 1,check.names = F,stringsAsFactors = F,header = T)

# 读取样本信息
# Read the sample information
sinfo <- read.table("data/002-easy_input_sinfo.txt.gz",sep = "\t",row.names = 1,check.names = F,stringsAsFactors = F,header = T)
# 查看亚型
# View subtypes
table(sinfo$PAM50) # 这里有5个亚型
# 查看队列
# View the queue
table(sinfo$Cohort) # 2个队列

# 计算距离矩阵（非相似性矩阵）
# Calculating Distance Matrix (Non-Similarity Matrix)
brca.dist <- vegdist(t(expr), # 注意行为观测（样本），列为特征（基因）# Attention rows are Observations (Sample),columns as Trait (Gene)
                     method = "euclidean") # method = "bray" for Bray-Curtis dissimilarity matrix

# 计算principal coordinates
# Calculate principal coordinates
pc <- cmdscale(brca.dist, eig = FALSE)

# 计算percentage of variance explained
# Calculate the percentage of variance explained
eig <- pcoa(brca.dist)
pct1 <- round(eig$values$Relative_eig[1]/sum(eig$values$Relative_eig), digits=3)*100
pct2 <- round(eig$values$Relative_eig[2]/sum(eig$values$Relative_eig), digits=3)*100
xlab.text = paste("PCoA1 [", pct1, "%]", sep = "") # 生成x轴标签 # Generate x-axis labels
ylab.text = paste("PCoA2 [", pct2, "%]", sep = "") # 生成y轴标签 # Generate y-axis labels

# 创建绘图信息
# Create drawing information
plotinfo <- cbind.data.frame(x = pc[,1],
                             y = pc[,2],
                             PAM50 = sinfo[rownames(pc),"PAM50"],
                             Cohort = sinfo[rownames(pc),"Cohort"],
                             Class = paste(sinfo[rownames(pc),"PAM50"], # 根据class信息确定颜色 # Determine the color based on the class information
                                           sinfo[rownames(pc),"Cohort"],
                                           sep = "_"))

# 为了使来自两个队列相同亚型的颜色相近，像这样修改因子，使得配对颜色可以对应上
# In order to make the colors from the same subtype of the two cohorts similar, modify the factor like this so that the paired colors can correspond
plotinfo$Class <- factor(plotinfo$Class, 
                         levels = c("Basal_TCGA","Basal_Yau",
                                    "Her2_TCGA","Her2_Yau",
                                    "LumA_TCGA","LumA_Yau",
                                    "LumB_TCGA","LumB_Yau",
                                    "Normal_TCGA","Normal_Yau"))

# 10个组（5个亚型*2个队列），定义10种颜色，采用配对颜色分别表示TCGA和Yau对应亚型
# 10 groups (5 subtypes * 2 cohorts), 10 colors are defined, and paired colors are used to represent the corresponding subtypes of TCGA and Yau
mycol <- brewer.pal(n = 10, name = "Paired") # Paired最多可设置12组颜色 # Paired can be set up to 12 groups of colors
plotinfo$color <- mycol[plotinfo$Class] # 匹配颜色 # Match the color

# 保存到文件
# Save to file
write.csv(plotinfo, "data/003-output_PCoA1_PCoA2.csv.gz", quote = F)

# 产生基本图看一下效果，可以看到不同的亚型还是可以分开的
# Generate a basic diagram and look at the effect, you can see that the different subtypes can be separated
pdf("basic scatter plot.pdf", width = 5,height = 5)
par(bty="o", mgp = c(1.9,.33,0), mar=c(3.1,3.1,2.1,2.1)+.1, las=1, tcl=-.25)
plot(plotinfo$x,
     plotinfo$y,
     pch = 19,
     col = plotinfo$color,
     xlab = xlab.text,
     ylab = ylab.text)
invisible(dev.off())

plotinfo2 <- NULL
for (i in unique(plotinfo$Class)) {
  tmp <- plotinfo[plotinfo$Class == i,] # 取出当前亚型当前来源下的数据 # Retrieve the data from the current source of the current subtype
  avgx <- mean(tmp$x) # 计算横坐标均值 # Calculate the mean abscissa value
  avgy <- mean(tmp$y) # 计算纵坐标均值 # Calculate the mean ordinate of the ordinate
  sdx <- sd(tmp$x) # 计算横坐标标准差 # Calculate the abscissa standard deviation
  sdy <- sd(tmp$y) # 计算纵坐标标准差 # Calculate the standard deviation of the ordinate
  
  plotinfo2 <- rbind.data.frame(plotinfo2,
                                data.frame(Class = i,
                                           color = unique(tmp$color), # 添加颜色 # Add color
                                           shape = ifelse(unique(tmp$Cohort) == "TCGA", # 如果是TCGA就实心圆 # If it is a TCGA, it is a solid circle
                                                          "closed","opened"), # 如果是Yau就为空心圆 # If it is Yau, it is a hollow circle
                                           label = switch(i, # 创建简易标签以显示在圆中 # Create a simple label to display in a circle
                                                          "Her2_TCGA" = "HT",
                                                          "Normal_TCGA" = "NT",
                                                          "Basal_TCGA" = "BT",
                                                          "LumA_TCGA" = "LaT",
                                                          "LumB_TCGA" = "LbT",
                                                          "Her2_Yau" = "HY",
                                                          "Normal_Yau" = "NY",
                                                          "Basal_Yau" = "BY",
                                                          "LumA_Yau" = "LaY",
                                                          "LumB_Yau" = "LbY"),
                                           avgx = avgx, # 添加圆的x位置 # Add the x-position of the circle
                                           avgy = avgy, # 添加圆的y位置 # Add the y-position of the circle
                                           sdx = sdx, # 添加圆的水平标准差 # Add the horizontal standard deviation of the circle
                                           sdy = sdy, # 添加圆的垂直标准差 # Add the vertical standard deviation of the circle
                                           stringsAsFactors = F),
                                stringsAsFactors = F)
}

# 保存到文件
# Save to file
write.csv(plotinfo2, "data/004-output_av_sd.csv.gz", quote = F)

# 绘图
# Drawing
pdf("PCoA.pdf", width = 5,height = 5)
par(bty="o", mgp = c(1.9,.33,0), mar=c(3.1,3.1,2.1,2.1)+.1, las=1, tcl=-.25)
# 根据上面的基础图像，调整横轴纵轴的宽度，生成一张空白图像
# Based on the base image above, adjust the width of the horizontal and vertical axes to generate a blank image
plot(NULL,NULL,
     xlab = xlab.text,
     ylab = ylab.text,
     xlim = c(-25,25),
     ylim = c(-20,20))

# 先产生误差线，这样可以被后面的圆挡住
# Error bars are generated first, so that they can be blocked by the circles that follow
for (i in 1:nrow(plotinfo2)) {
  tmp <- plotinfo2[i,]
  
  # 产生横向误差线
  # Generate transverse error bars
  lines(x = c(tmp$avgx - tmp$sdx,
              tmp$avgx + tmp$sdx),
        y = c(tmp$avgy, tmp$avgy),
        lty = ifelse(tmp$shape == "closed",1,2), # 如果是closed就是实线，否则为虚线 # If it is closed, it is a solid line, otherwise it is a dotted line
        col = tmp$color,
        lwd = 2)
  
  # 产生横向误差线的封口线
  # A sealing line that produces transverse error bars
  lines(x = c(tmp$avgx - tmp$sdx,
              tmp$avgx - tmp$sdx),
        y = c(tmp$avgy - 0.5, # 宽度根据情况调整 # The width is adjusted according to the situation
              tmp$avgy + 0.5),
        col = tmp$color,
        lwd = 2)
  lines(x = c(tmp$avgx + tmp$sdx,
              tmp$avgx + tmp$sdx),
        y = c(tmp$avgy - 0.5,
              tmp$avgy + 0.5),
        col = tmp$color,
        lwd = 2)
  
  # 产生纵向误差线
  # Generate longitudinal error bars
  lines(x = c(tmp$avgx, tmp$avgx),
        y = c(tmp$avgy - tmp$sdy,
              tmp$avgy + tmp$sdy),
        lty = ifelse(tmp$shape == "closed",1,2),
        col = tmp$color,
        lwd = 2)
  
  # 产生纵向误差线的封口线
  # # Generate longitudinal error bars and sealing lines
  lines(x = c(tmp$avgx - 0.5,
              tmp$avgx + 0.5),
        y = c(tmp$avgy + tmp$sdy,
              tmp$avgy + tmp$sdy),
        col = tmp$color,
        lwd = 2)
  lines(x = c(tmp$avgx - 0.5,
              tmp$avgx + 0.5),
        y = c(tmp$avgy - tmp$sdy,
              tmp$avgy - tmp$sdy),
        col = tmp$color,
        lwd = 2)
}

# 后添加圆，以挡住误差线
# Add a circle to block the error bars
points(plotinfo2$avgx,
       plotinfo2$avgy,
       pch = ifelse(plotinfo2$shape == "closed",19,21), # 如果为closed就是实心圆，否则为空心圆 # If it is closed, it is a solid circle, otherwise it is a hollow circle
       bg = ifelse(plotinfo2$shape == "closed",plotinfo2$color,"white"), # 填充背景色，如果为closed就是为该颜色，否则为白色 # Fill the background color, if it is closed, it is this color, otherwise it is white
       col = plotinfo2$color, # 填充边框颜色 # Fill the border color
       lwd = 2, # 边框粗细 # Border thickness
       cex = 5) # 圆的大小 # The size of the circle

# 添加文本
# Add text
text(plotinfo2$avgx,
     plotinfo2$avgy,
     plotinfo2$label,
     col = ifelse(plotinfo2$shape == "closed","white",plotinfo2$color), # 如果是实心圆文字为白色，否则为对应颜色 # If it is a solid circle, the text is white, otherwise it is the corresponding color
     cex = 1.1)

# 关闭图像句柄
# Close the image handle
invisible(dev.off())