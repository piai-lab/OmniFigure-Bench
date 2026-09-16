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