# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
# 加载WGCNA包，用于加权基因共表达网络分析
# Load the WGCNA package for weighted gene co-expression network analysis
library(WGCNA)

# 加载ClassDiscovery包，用于癌症类型分类等发现任务
# Load the ClassDiscovery package for cancer type classification and other discovery tasks
library(ClassDiscovery)

# 加载gplots包，提供各种绘图函数增强可视化
# Load the gplots package which provides various plotting functions to enhance visualization
library(gplots)

# 加载pheatmap包，用于绘制精美的热图
# Load the pheatmap package for creating beautiful heatmaps
library(pheatmap)

# 设置环境变量使R显示英文报错信息，便于查找解决方案
# Set environment variable to display error messages in English for easier troubleshooting
Sys.setenv(LANGUAGE = "en") 

# 禁止字符串自动转换为因子类型，避免数据处理中的意外转换
# Disable automatic conversion of strings to factors to avoid unexpected data type conversions
options(stringsAsFactors = FALSE) 

### 读取表达数据
# 从easy_input_data.txt文件读取表达数据，使用制表符分隔，禁用列名检查和字符串转因子
# Read expression data from easy_input_data.txt file, using tab separator, disabling column name checks and string-to-factor conversion
example.data <- read.table("data/001-easy_input_data.txt.gz",sep = "\t",check.names = F,stringsAsFactors = F,header = T,row.names = 1)

# 查看数据前3行和3列的基本情况
# View the first 3 rows and 3 columns of the data to understand its structure
example.data[1:3,1:3]

# 转置数据框，使基因作为列、样本作为行，符合WGCNA输入格式要求
# Transpose the data frame so that genes are columns and samples are rows, meeting WGCNA input format requirements
example.data <- as.data.frame(t(example.data))

# 是否需要测试样本或特征质量，或是否需要移除离群点，不属于本需求的目的，可参考FigureYa15WGCNA了解更多预处理工作
# Whether to test sample/feature quality or remove outliers is not the purpose of this requirement. Refer to FigureYa15WGCNA for more preprocessing steps


### 读取表型数据（其他变量）
# 从easy_input_anno.txt文件读取表型数据，使用制表符分隔，禁用列名检查和字符串转因子
# Read phenotype data from easy_input_anno.txt file, using tab separator, disabling column name checks and string-to-factor conversion
example.anno <- read.table("data/002-easy_input_anno.txt.gz",sep = "\t",check.names = F,stringsAsFactors = F,header = T,row.names = 1)

# 确保表型数据的样本顺序与表达数据一致（按行名匹配）
# Ensure phenotype data samples are in the same order as expression data (match by row names)
example.anno <- example.anno[rownames(example.data),]

# 查看表型数据的基本结构
# View the basic structure of the phenotype data
head(example.anno)

# 网络构建函数：基于输入数据构建加权基因共表达网络并进行模块识别
# Network construction function: Builds a weighted gene co-expression network and performs module identification based on input data
# indata: 输入表达矩阵，行为样本，列为基因
# indata: Input expression matrix with samples as rows and genes as columns
# power: 软阈值幂参数，用于构建邻接矩阵
# power: Soft thresholding power parameter for constructing the adjacency matrix
# TOMType: TOM矩阵类型，可选"unsigned"、"signed"等
# TOMType: Type of TOM matrix, options include "unsigned", "signed", etc.
# clustMethod: 层次聚类方法，如"average"、"complete"等
# clustMethod: Hierarchical clustering method, e.g., "average", "complete", etc.
# cutHeight: 动态树剪枝的高度阈值
# cutHeight: Height threshold for dynamic tree cutting
# deepSplit: 模块分割深度参数，值越大分割越精细
# deepSplit: Depth parameter for module splitting, higher values result in finer splits
# minClusterSize: 最小模块大小
# minClusterSize: Minimum module size
# isprefix: 是否使用前缀命名模块
# isprefix: Whether to use prefixes for module names
# prefix: 模块命名前缀
# prefix: Prefix for module names
netconstruct <- function(indata=NULL, power=NULL, TOMType="unsigned",clustMethod="average",cutHeight=0.995,deepSplit=1,minClusterSize=30,isprefix=F,prefix="P") {
  # 计算邻接矩阵：基于表达数据和软阈值构建基因共表达网络
  # Calculate adjacency matrix: Build gene co-expression network based on expression data and soft threshold
  adj = adjacency(indata, power = power)
  
  # 计算拓扑重叠矩阵(TOM)：评估基因间的网络相似性
  # Calculate Topological Overlap Matrix (TOM): Evaluate network similarity between genes
  TOM = TOMsimilarity(adj, TOMType = TOMType) 
  
  # 转换为不相似性矩阵并设置行列名
  # Convert to dissimilarity matrix and set row/column names
  dissTOM = 1 - TOM; dimnames(dissTOM) <- list(colnames(indata),colnames(indata))
  
  # 基于TOM不相似性进行层次聚类
  # Perform hierarchical clustering based on TOM dissimilarity
  hierTOM=hclust(as.dist(dissTOM),clustMethod)
  
  # 原文提到使用 hybrid dynamic branch-cutting
  # Original paper mentions using hybrid dynamic branch-cutting
  
  # 动态树剪枝识别共表达模块
  # Dynamic tree cutting to identify co-expression modules
  dynamicMods=cutreeDynamic(hierTOM,
                            distM=dissTOM,
                            method = "hybrid",
                            cutHeight=cutHeight,
                            deepSplit=deepSplit, 
                            pamRespectsDendro=FALSE,
                            minClusterSize=minClusterSize)
  
  # 根据isprefix参数决定模块命名方式
  # Determine module naming convention based on isprefix parameter
  if(!isprefix) {
    dynamicLabels <-  labels2colors(dynamicMods) # 转为颜色
  } else {
    dynamicLabels=paste0(prefix,sprintf("%03d",dynamicMods)) # 按照例文修改module名字
  }
  
  # 显示各模块中的基因数目
  # Display the number of genes in each module
  print(table(dynamicLabels))
  
  # 计算模块特征基因(模块本征基因)
  # Calculate module eigengenes (representative expression profiles for each module)
  MEList = moduleEigengenes(indata, colors = dynamicLabels)
  MEs = MEList$eigengenes
  
  # 移除特征基因列名中的"ME"前缀
  # Remove "ME" prefix from eigengene column names
  colnames(MEs) <- gsub("ME","",colnames(MEs))
  
  # 返回网络构建结果：包括TOM不相似性矩阵、聚类树、模块标签和特征基因
  # Return network construction results: including TOM dissimilarity matrix, clustering tree, module labels, and eigengenes
  return(list(dissTOM=dissTOM, hierTOM=hierTOM, dynamicMods=dynamicMods, dynamicLabels=dynamicLabels, MEs=MEs))
}

# 设置待测试的软阈值参数范围（1-10及12-20的偶数）
# Set the range of soft thresholding powers to test (1-10 and even numbers from 12-20)
powers=c(c(1:10),seq(from=12,to=20,by=2))

# 执行软阈值选择：评估不同幂参数对网络无标度特性的拟合程度
# Perform soft threshold selection: Evaluate how different power parameters fit the scale-free topology
sft=pickSoftThreshold(example.data,powerVector=powers)

# 保存无标度拟合度和平均连接度可视化结果
# Save visualizations of scale-free topology fit and mean connectivity
pdf("picksoftthreshold.pdf")
par(mfrow=c(1,2))

# 绘制无标度拓扑模型拟合度图
# Plot scale-free topology model fit
plot(sft$fitIndices[,1],
     -sign(sft$fitIndices[,3])*sft$fitIndices[,2],
     xlab="Soft Threshold (power)",ylab="Scale Free Topology Model Fit, signed R??2",type="n",main=paste("Scale independence"))
text(sft$fitIndices[,1],
     -sign(sft$fitIndices[,3])*sft$fitIndices[,2],
     labels=powers,col="red")
abline(h=0.90,col="red") # 添加R²=0.9的参考线

# 绘制平均连接度图
# Plot mean connectivity
plot(sft$fitIndices[,1],sft$fitIndices[,5],type="n",
     xlab="Soft Threshold (power)",ylab="Mean Connectivity",
     main=paste("Mean connectivity"))
text(sft$fitIndices[,1],sft$fitIndices[,5],labels=powers,
     col="red")
invisible(dev.off())

# 从示例数据可以看到，从6开始进入"平台期"，因此设置power为6
# Based on the example data, the "plateau" starts at power=6, so we choose this value
softPower = 6