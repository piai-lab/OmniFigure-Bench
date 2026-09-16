# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)
# 设置knitr代码块的全局选项 / Set global options for knitr code chunks

source("install_dependencies.R")

library(tidyverse)      # 数据处理和可视化工具集 | Data processing and visualization toolkit
library(magrittr)       # 提供管道操作符 %>% | Provides pipe operator %>%
library(readxl)         # 读取Excel文件 | Read Excel files
library(stringr)        # 字符串处理工具 | String processing tools
library(forcats)        # 因子处理工具 | Factor processing tools
library(ComplexHeatmap) # 复杂热图绘制 | Complex heatmap plotting
library(RColorBrewer)   # 颜色方案 | Color schemes
Sys.setenv(LANGUAGE = "en") # 显示英文报错信息 | Display error messages in English
options(stringsAsFactors = FALSE) # 禁止chr转成factor | Prevent converting strings to factors

# 读取MAF文件 | Read MAF file
meta.maf <- as.data.frame(read_tsv("data/004-easy_input_meta.local-mutation.full.txt.gz", comment = "#"))
head(meta.maf)

# 读取两组样品名，仅在画图时需要它 | Read two groups of sample names, only needed for plotting
meta.mut <- read.table("data/001-easy_input_meta.mut.txt.gz")[,1]  # 转移组样品名 | Metastasis group sample names
local.mut <- read.table("data/002-easy_input_local.mut.txt.gz")[,1]  # 原发组样品名 | Primary group sample names

# 确认Tumor_Seq_Allele1和Tumor_Seq_Allele2是否一致（见MutSigCV教程） | Check if Tumor_Seq_Allele1 and Tumor_Seq_Allele2 are identical (see MutSigCV tutorial)
if(!identical(meta.maf$Tumor_Seq_Allele1,meta.maf$Tumor_Seq_Allele2)) {

  cat("Tumor_Seq_Allele1 and Tumor_Seq_Allele2 should be the same!\n")  # 提示两个等位基因列应保持一致 | Prompt that the two allele columns should be identical
  cat("Processing is running...\n")  # 提示正在处理数据 | Indicate data processing in progress
  meta.maf$Tumor_Seq_Allele1 <- meta.maf$Tumor_Seq_Allele2  # 将Allele2的值赋给Allele1，确保两者一致 | Assign Allele2 values to Allele1 to ensure consistency
  if(all(meta.maf$Tumor_Seq_Allele1 == meta.maf$Tumor_Seq_Allele2) &  !all(meta.maf$Tumor_Seq_Allele1 == meta.maf$Reference_Allele)) {
    cat("Your data is free to go now!\n")  # 确认数据已处理完毕且符合要求 | Confirm data processing is complete and meets requirements
  }
}

# 选择MutSigCV算法需要的列，输出到当前文件夹 | Select columns required by MutSigCV algorithm and output to current directory
outTable <- meta.maf %>%
  select(Hugo_Symbol,               # 基因名称 | Gene name
         Tumor_Sample_Barcode,      # 肿瘤样本条形码 | Tumor sample barcode
         Variant_Classification,    # 变异分类 | Variant classification
         Reference_Allele,          # 参考等位基因 | Reference allele
         Tumor_Seq_Allele1,         # 肿瘤测序等位基因1 | Tumor sequencing allele 1
         Tumor_Seq_Allele2)         # 肿瘤测序等位基因2 | Tumor sequencing allele 2
write.table(outTable,              # 输出表格 | Output table
            "data/008-meta.local-mutation.full_for_MutSig_input.txt.gz",  # 输出文件名 | Output file name
            sep = "\t",            # 使用制表符分隔 | Separate with tab
            row.names = F,         # 不包含行名 | Exclude row names
            quote = F)             # 不使用引号引述文本 | Do not enclose text with quotes

# 读取MutSigCV输出的显著突变基因结果 | Read significant mutated genes output from MutSigCV
mutsigcv <- read.table("data/003-meta.local-mutation.full_MutSig_output.sig_genes.txt.gz", 
                       sep = "\t",           # 指定制表符分隔 | Specify tab separator
                       row.names = 1,        # 使用第一列作为行名 | Use first column as row names
                       header = T,           # 包含表头 | Include header
                       stringsAsFactors = F) # 禁止自动转换字符串为因子 | Prevent string to factor conversion

# 筛选q值小于0.05的显著突变基因 | Filter significantly mutated genes with q-value < 0.05
mutsigcv <- rownames(mutsigcv[mutsigcv$q < 0.05,])  # q值：多重假设检验校正后的p值 | q-value: p-value adjusted for multiple hypothesis testing

# 查看筛选得到的显著突变基因 | View the filtered significant mutated genes
mutsigcv

### 设置颜色 ### | Set colors
jco <- c("#2874C5","#EABF00")  # JCO杂志配色方案 | JCO journal color scheme
lightgrey <- "#dcddde"          # 浅灰色背景 | Light gray background

# 提取指定样本的突变数据 | Extract mutation data for specified samples
mutsig.maf <- as.data.frame(meta.maf[which(meta.maf$Tumor_Sample_Barcode %in% c(meta.mut,local.mut)),
                                     c("Tumor_Sample_Barcode","Hugo_Symbol","Variant_Classification")])

# 重塑数据为宽格式，适合OncoPrint绘图 | Reshape data to wide format for OncoPrint plotting
onco.input <- reshape(data = mutsig.maf,
                      idvar = "Hugo_Symbol",           # 基因名作为标识变量 | Gene name as identifier
                      timevar = "Tumor_Sample_Barcode",# 样本名作为时间变量 | Sample ID as time variable
                      direction = "wide")              # 转换为宽格式 | Convert to wide format

# 清理列名，去除前缀 | Clean column names by removing prefix
colnames(onco.input) <- gsub("Variant_Classification.","",colnames(onco.input))
onco.input[is.na(onco.input)] <- ""  # 将缺失值替换为空字符串 | Replace NA with empty string
rownames(onco.input) <- onco.input$Hugo_Symbol  # 设置行名为基因名 | Set row names to gene names

# 重命名特殊变异类型，避免符号问题 | Rename special variant types to avoid symbol issues
onco.input[onco.input == "5'Flank"] <- "Flank5"
onco.input[onco.input == "3'Flank"] <- "Flank3"
onco.input[onco.input == "5'UTR"] <- "UTR5"
onco.input[onco.input == "3'UTR"] <- "UTR3"
onco.input <- onco.input[,-1]  # 移除第一列(基因名重复列) | Remove first column (duplicate gene name)

# 筛选显著突变基因并按样本类型排序 | Filter significant genes and sort by sample type
mygene <- onco.input[mutsigcv,c(meta.mut,local.mut)]  # 按Meta/Local样本排序 | Sort by Meta/Local samples

# 收集所有变异类型 | Collect all variant types
type <- c()
for (i in 1:nrow(mygene)) {
  tmp <- as.character(mygene[i,])
  type <- unique(c(type,tmp))
}
type  # 输出变异类型用于调整颜色 | Output variant types for color adjustment

# 创建光谱渐变调色板 | Create spectral color palette
mycol <- colorRampPalette(brewer.pal(11,'Spectral'))(12)[12:1]  # 反转色序 | Reverse color order

# 定义每种变异类型的绘图函数 | Define plotting functions for each variant type
alter_fun = list(
  background = function(x, y, w, h) {  # 背景色 | Background color
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = lightgrey, col = NA))
  },
  Missense_Mutation = function(x, y, w, h) {  # 错义突变 | Missense mutation
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[1], col = NA)) 
  },
  Nonsense_Mutation = function(x, y, w, h) {  # 无义突变 | Nonsense mutation
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[2], col = NA)) 
  },
  Frame_Shift_Del = function(x, y, w, h) {  # 移码缺失 | Frameshift deletion
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[3], col = NA)) 
  },
  Frame_Shift_Ins = function(x, y, w, h) {  # 移码插入 | Frameshift insertion
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[4], col = NA)) 
  },
  UTR5 = function(x, y, w, h) {  # 5'非翻译区变异 | 5'UTR variant
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[5], col = NA)) 
  },
  Splice_Site = function(x, y, w, h) {  # 剪接位点变异 | Splice site variant
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[6], col = NA)) 
  },
  Silent = function(x, y, w, h) {  # 沉默突变 | Silent mutation
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[7], col = NA)) 
  },
  UTR3 = function(x, y, w, h) {  # 3'非翻译区变异 | 3'UTR variant
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[8], col = NA)) 
  },
  In_Frame_Del = function(x, y, w, h) {  # 框内缺失 | In-frame deletion
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[9], col = NA))
  },
  Flank5 = function(x, y, w, h) {  # 5'侧翼区变异 | 5'Flank variant
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[10], col = NA))
  },
  Intron = function(x, y, w, h) {  # 内含子变异 | Intron variant
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[11], col = NA)) 
  },
  In_Frame_Ins = function(x, y, w, h) {  # 框内插入 | In-frame insertion
    grid.rect(x, y, w-unit(0.5, "mm"), h-unit(0.5, "mm"), gp = gpar(fill = mycol[12], col = NA)) 
  }
)

# 定义变异类型与颜色的映射 | Define color mapping for variant types
col = c("Missense_Mutation" = mycol[1], 
        "Nonsense_Mutation" = mycol[2], 
        "Frame_Shift_Del" = mycol[3], 
        "Frame_Shift_Ins" = mycol[4], 
        "UTR5" = mycol[5],
        "Splice_Site" = mycol[6],
        "Silent" = mycol[7],
        "UTR3" = mycol[8],
        "In_Frame_Del" = mycol[9],
        "Flank5" = mycol[10],
        "Intron" = mycol[11],
        "In_Frame_Ins" = mycol[12])

# 创建样本注释信息 | Create sample annotations
my_annotation = HeatmapAnnotation(df = data.frame(MetaStatus=rep(c("Meta","Local"),c(49,144))),
                                  col = list(MetaStatus=c("Meta"=jco[2],"Local"=jco[1])))

# 绘制OncoPrint热图并保存为PDF | Generate OncoPrint heatmap and save as PDF
pdf("oncoprint_mutsigcv_detailed_variationtype.pdf",width = 10,height = 4)
oncoPrint(mygene, alter_fun = alter_fun, col = col,
          show_pct = T,                # 左侧显示突变百分比 | Show mutation percentage on left
          column_title = "",           # 列标题为空 | Empty column title
          bottom_annotation = my_annotation,  # 底部添加样本注释 | Add sample annotation at bottom
          show_heatmap_legend=T,       # 显示图例 | Show legend
          column_title_gp = gpar(fontsize = 8),  # 列标题字体大小 | Column title font size
          row_names_gp = gpar(fontsize = 7),     # 行名(基因名)字体大小 | Row name font size
          column_names_gp = gpar(fontsize = 6))  # 列名(样本名)字体大小 | Column name font size
dev.off()