# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)
# 设置knitr的全局代码块选项 / Set global chunk options for knitr

source("install_dependencies.R")

# 加载必要的R包 / Load required R packages
library(org.Hs.eg.db)  # 人类基因注释数据库 / Human gene annotation database
library(GOSemSim)      # GO语义相似性分析 / GO semantic similarity analysis
library(reshape2)      # 数据重塑工具 / Data reshaping tools
library(ggplot2)       # 高级绘图系统 / Advanced plotting system

# 设置系统语言环境为英文（显示英文报错信息） / Set system language to English (show error messages in English)
Sys.setenv(LANGUAGE = "en") 

# 全局设置：禁止自动将字符串转换为因子 / Global option: prevent automatic conversion of strings to factors
options(stringsAsFactors = FALSE) 

# 读取CSV文件到数据框 / Read CSV file into a dataframe
# 参数说明:
# "data/001-easy_input.csv.gz" - 输入文件名，应放在工作目录或指定完整路径
# header默认为TRUE，即第一行为列名
# Parameters:
# "data/001-easy_input.csv.gz" - input filename, should be in working directory or provide full path
# header=TRUE by default (first row as column names)
id_gsym <- read.csv("data/001-easy_input.csv.gz")

# 将ENTREZID列转换为字符型 / Convert ENTREZID column to character type
# 原因:
# 1. ENTREZID虽然是数字但实质是分类变量
# 2. 避免数值计算或科学计数法显示问题
# Reasons:
# 1. ENTREZID are numeric identifiers but categorical in nature
# 2. Prevents numeric operations or scientific notation display
id_gsym$ENTREZID <- as.character(id_gsym$ENTREZID)

# 显示数据前6行 / Display first 6 rows of data
# 功能:
# 1. 快速检查数据结构
# 2. 验证数据读取是否正确
# Purpose:
# 1. Quick check of data structure
# 2. Verify data was read correctly
head(id_gsym)

# 用godata()函数来构建相应物种的Molecular Function本体的GO DATA
# Using godata() to build GO DATA for Molecular Function ontology of the corresponding species
# 参数说明/Parameters:
# 'org.Hs.eg.db' - 人类基因注释数据库/Human gene annotation database
# ont="MF" - 指定分子功能本体/Specify Molecular Function ontology
# computeIC = FALSE - 不计算信息内容/Do not compute information content
mf <- godata('org.Hs.eg.db', ont="MF", computeIC = FALSE)

# 用godata()函数来构建相应物种的Cellular Component本体的GO DATA
# Using godata() to build GO DATA for Cellular Component ontology of the corresponding species
# ont="CC" - 指定细胞组分本体/Specify Cellular Component ontology
cc <- godata('org.Hs.eg.db', ont="CC", computeIC = FALSE)

# 注释掉的BP本体构建代码（可根据需要取消注释）
# Commented BP ontology construction code (can be uncommented if needed)
# bp <- godata('org.Hs.eg.db', ont="BP", computeIC = FALSE)


# 用mgeneSim来计算MF本体，基因之间的语义相似度，结果为一个行列相同的矩阵
# Using mgeneSim to calculate semantic similarity between genes for MF ontology, returns a symmetric matrix
# 参数说明/Parameters:
# id_gsym$ENTREZID - 输入基因的ENTREZ ID列表/Input list of ENTREZ IDs
# semData = mf - 使用MF本体的GO DATA/Use GO DATA for MF ontology
# measure = "Wang" - 使用Wang相似度度量方法/Use Wang similarity measure
# drop = NULL - 不丢弃任何结果/Do not drop any results
# combine = "BMA" - 使用最佳匹配平均法组合结果/Use Best-Match Average to combine results
simmf <- mgeneSim(id_gsym$ENTREZID, semData = mf, measure = "Wang", drop = NULL, combine = "BMA")

# 计算CC本体的基因语义相似度
# Calculate gene semantic similarity for CC ontology
simcc <- mgeneSim(id_gsym$ENTREZID, semData = cc, measure = "Wang", drop = NULL, combine = "BMA")

# 注释掉的BP本体相似度计算代码
# Commented BP ontology similarity calculation code
# simbp <- mgeneSim(id_gsym$ENTREZID, semData = bp, measure = "Wang", drop = NULL, combine = "BMA")


# 提取既有CC又有MF的基因（交集）
# Extract genes that have both CC and MF annotations (intersection)
comlist <- intersect(rownames(simcc), rownames(simmf))

# 注释掉的BP交集代码（如果使用BP需取消注释）
# Commented BP intersection code (uncomment if using BP)
# comlist <- intersect(comlist, rownames(simbp))

# 筛选只包含共有基因的相似度矩阵
# Filter similarity matrices to include only common genes
simmf <- simmf[comlist, comlist]
simcc <- simcc[comlist, comlist]
# simbp <- simbp[comlist, comlist]

# 设置数据框的行名为ENTREZID并筛选共有基因
# Set dataframe row names as ENTREZID and filter for common genes
row.names(id_gsym) <- id_gsym$ENTREZID
id_gsym <- id_gsym[comlist,]


# 计算基因在MF和CC本体下的几何平均值
# Calculate geometric mean of gene similarities from MF and CC ontologies
# 这种方法可以同时考虑基因的分子功能和细胞定位信息
# This approach combines information about molecular function and cellular localization
fsim <- sqrt(simmf * simcc)

# 注释掉的MF+CC+BP三本体几何平均值计算代码
# Commented code for geometric mean of MF+CC+BP ontologies
# fsim <- (simmf * simcc * simbp)^(1/3)

# 如果想要完全重复Guangchuang Yu文章里的图，请从这里导入当年计算的fsim。
# If you want to exactly reproduce the figures from Y's paper, load the pre-calculated fsim here
# 注意：使用预先计算的结果可确保完全重复性，但会跳过前面的计算步骤
# Note: Using pre-computed results ensures exact reproducibility but skips previous calculation steps
# (load("fsim.rda"))  # 此行已被注释，取消注释即可使用预先计算结果
                      # This line is commented, uncomment to use pre-computed results

# 将基因的名字由ENTREZID改为gene symbol，方便看懂。
# Convert gene names from ENTREZID to gene symbols for better readability
# 使用id_gsym数据框中的SYMBOL列替换行列名称
# Replace row and column names using SYMBOL column from id_gsym dataframe
colnames(fsim) = id_gsym$SYMBOL
rownames(fsim) = id_gsym$SYMBOL

# 将基因自己和自己的相似度设为NA，方便接下来去掉。
# Set self-similarity scores (diagonal) to NA for subsequent removal
# 原因：基因与自身的相似度总是1，会干扰后续分析
# Reason: Self-similarity is always 1 and may interfere with downstream analysis
for (i in 1:ncol(fsim)){
  fsim[i,i] <- NA  # 将对角线元素设为NA/Set diagonal elements to NA
}

# 把宽格式数据转化成长格式，其实就是把正方形矩阵转成三列
# Convert wide format to long format (matrix to three-column dataframe)
# 结果包含三列：Var1(基因1), Var2(基因2), value(相似度)
# Result contains: Var1(gene1), Var2(gene2), value(similarity)
y <- melt(fsim) 

# 删掉带NA的行（包括对角线和自己比自己的情况）
# Remove rows with NA (including diagonal self-comparisons)
y <- y[!is.na(y$value),]  

# 把每两个基因之间的相似度保存到文件，只需要保存第一列基因名和第三列数值
# Save pairwise gene similarities to file, keeping only gene names and similarity scores
# 输出格式：CSV文件，包含两列（基因对和相似度值）
# Output format: CSV file with two columns (gene pair and similarity score)
write.csv(y[,c(1,3)],  # 选择第1列（基因1）和第3列（相似度）
                       # Select column 1 (gene1) and 3 (similarity)
       "data/002-very_easy_input.csv.gz",  # 输出文件名/output filename
       row.names = F)  # 不保存行名/exclude row names

# 读取基因相似度数据文件
# Read gene similarity data file
# 文件包含两列：Var1(基因1)和value(相似度值)
# File contains two columns: Var1(gene1) and value(similarity score)
y <- read.csv("data/002-very_easy_input.csv.gz")
head(y)  # 查看前几行数据/Check first few rows of data

# 计算每个基因与其他基因相似度的平均值
# Calculate mean similarity score for each gene against all others
# aggregate()按Var1分组计算value的均值
# aggregate() groups by Var1 and calculates mean of value
y.mean <- aggregate(.~Var1, y, mean) 
m <- y.mean$value  # 提取均值向量/Extract mean values
names(m) <- y.mean$Var1  # 给均值向量命名/Name the mean vector with gene names

# 按平均值给基因名排序(便于后续可视化)
# Order gene names by mean similarity (for better visualization)
# 将Var1转换为因子并按均值排序
# Convert Var1 to factor ordered by mean similarity
y$Var1 <- factor(y$Var1, levels=names(sort(m)))

# 自定义统计函数用于箱线图
# Custom statistics function for boxplot
# 返回包含5个分位数和均值(替换中位数)的向量
# Returns vector with 5 percentiles and mean(replacing median)
f <- function(y) {
  r <- quantile(y, probs = c(0.05, 0.25, 0.5, 0.75, 0.95))  # 计算分位数/Calculate percentiles
  r[3] <- mean(y)  # 用均值替换中位数/Replace median with mean
  names(r) <- c("ymin", "lower", "middle", "upper", "ymax")  # 命名/Naming
  r
}

# 创建ggplot2箱线图
# Create ggplot2 boxplot
p1 <- ggplot(y, aes(Var1, value, fill = factor(Var1))) + 
  # 注释掉的配色方案(可取消注释使用)
  # Commented color scheme (can uncomment to use)
  # scale_fill_brewer(palette="Set3") + 
  
  guides(fill=FALSE) +  # 隐藏图例/Hide legend
  
  # 使用自定义统计函数绘制箱线图
  # Draw boxplot using custom statistics function
  stat_summary(fun.data= f, geom='boxplot') + 
  
  # 添加0.75参考线
  # Add reference line at 0.75
  geom_hline(aes(yintercept=0.75), linetype="dashed") + 
  
  coord_flip() +  # 翻转坐标轴/Flip coordinates
  xlab("") + ylab("") +  # 清空坐标轴标签/Clear axis labels
  
  # 设置坐标轴文本样式
  # Set axis text style
  theme(axis.text.x = element_text(family = "Arial", size = 16, face = "bold"),
        axis.text.y = element_text(family = "Arial", size = 16, face = "bold")) + 
  
  theme_bw() +  # 使用黑白主题/Use black-and-white theme
  theme(panel.border=element_rect(size=1))  # 设置边框粗细/Set border thickness

# 显示图形/Display plot
p1

# 保存图形到PDF文件
# Save plot to PDF file
# 默认保存最后显示的图形
# By default saves last displayed plot
ggsave("friends_box.pdf",
       width = 8,  # 宽度/width in inches
       height = 6,  # 高度/height in inches
       dpi = 300)  # 分辨率/resolution

# 加载自定义的小提琴图几何对象
# Load custom flat violin plot geometry
# 注：需确保geom_flat_violin.R在同一目录下
# Note: Ensure geom_flat_violin.R is in the working directory
source("geom_flat_violin.R")

# 读取基因相似度数据
# Read gene similarity data
y <- read.csv("data/002-very_easy_input.csv.gz")
head(y)  # 查看数据结构/Check data structure
unique(y$Var1)  # 查看唯一基因列表/View unique gene list

# 计算各基因相似度均值
# Calculate mean similarity per gene
y.mean <- aggregate(.~Var1, y, mean) 
m <- y.mean$value
names(m) <- y.mean$Var1

# 按均值排序基因因子水平
# Order gene factor levels by mean similarity
y$Var1 <- factor(y$Var1, levels=names(sort(m))) 

# 创建雨云图(Raincloud plot)
# Create raincloud plot (combination of violin, box and dot plots)
p2 <- ggplot(y, aes(Var1, value, fill = Var1)) +
  # 注释的配色方案(可取消注释使用)
  # Commented color scheme (can uncomment to use)
  # scale_fill_brewer(palette="Set2") +
  
  guides(fill=FALSE) +  # 隐藏填充图例/Hide fill legend
  
  # 扁平化小提琴图(左侧分布)
  # Flat violin plot (left side distribution)
  geom_flat_violin(position=position_nudge(x=.2)) +
  
  # 注释的散点图方案(二选一)
  # Commented jitter option (choose one)
  # geom_jitter(aes(color=Var1), width=.15) + guides(color=FALSE) +
  
  # 堆叠点图(显示数据点密度)
  # Dot plot showing data point density
  geom_dotplot(binaxis="y", stackdir="down", dotsize=.35) +
  
  # 精简箱线图(右侧)
  # Slim boxplot (right side)
  geom_boxplot(width=.1, position=position_nudge(x=.1)) +
  
  # 0.75相似度参考线
  # 0.75 similarity reference line
  geom_hline(aes(yintercept=0.75), linetype="dashed") +
  
  # 坐标轴设置
  # Coordinate settings
  coord_flip() +  # 翻转坐标/Flip coordinates
  xlab("") + ylab("") +  # 空轴标签/Blank axis labels
  
  # 文本样式设置
  # Text styling
  theme(axis.text.x = element_text(family = "Arial", size = 16, face = "bold"),
        axis.text.y = element_text(family = "Arial", size = 16, face = "bold")) + 
  
  theme_bw() +  # 黑白主题/Black and white theme
  theme(panel.border=element_rect(size=1))  # 边框粗细/Border thickness

# 显示图形/Display plot
p2

# 保存为PDF
# Save as PDF
ggsave("friends_raincloud.pdf",
       width = 10,  # 更宽的画布/Wider canvas
       height = 8,  # 更高的画布/Taller canvas
       dpi = 300)   # 高分辨率/High resolution

# 加载cowplot包用于图形排版
# Load cowplot package for plot arrangement
library(cowplot)

# 将p1和p2两个图形组合在一起
# Combine p1 and p2 plots together
# 参数说明/Parameters:
# p1, p2 - 要组合的ggplot2图形对象/ggplot2 objects to combine
# labels = c("A", "B") - 为子图添加标签A和B/Add labels A and B to subplots
# align = "h" - 水平对齐图形/Horizontal alignment of plots
plot_grid(p1, p2, labels = c("A", "B"), align = "h")

# 保存组合图形为PDF文件
# Save combined plot as PDF file
# 默认参数会保存最后一个显示的图形
# Default parameters will save the last displayed plot
ggsave("friends.pdf",
       width = 14,      # 宽度14英寸/Width 14 inches 
       height = 7,      # 高度7英寸/Height 7 inches
       dpi = 300)       # 分辨率300dpi/Resolution 300dpi

# 高级排版选项(注释掉的备用方案)
# Advanced layout options (commented alternatives)
# plot_grid(p1, p2, 
#           labels = c("A", "B"), 
#           label_size = 12,                 # 标签大小/Label size
#           align = "hv",                    # 水平和垂直对齐/Horizontal and vertical alignment
#           ncol = 2,                        # 2列布局/2-column layout
#           rel_widths = c(1, 1.3))          # 相对宽度/Relative widths