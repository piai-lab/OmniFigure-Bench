# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(ggplot2)
library(dplyr)
library(tidyverse)
library(readr)
library(maftools)

# 显示英文报错信息
# Show English error messages
Sys.setenv(LANGUAGE = "en") 

# 禁止chr转成factor
# Prevent character-to-factor conversion
options(stringsAsFactors = FALSE) 

maf <- read_tsv("data/003-easy_input_two_genes.txt.gz", comment = "#")

# 定义需要保留的列
# Define columns to keep
label <- c("Tumor_Sample_Barcode",
           "Hugo_Symbol",
           "Chromosome",
           "Start_Position",
           "End_Position",
           "Variant_Classification",
           "Variant_Type",
           "Reference_Allele",
           "Tumor_Seq_Allele1",
           "Tumor_Seq_Allele2")

# 保存一些可能会用到的列
# Keep potentially useful columns
maf <- maf[,label] 

mut.binary <- matrix(0,nrow = length(unique(maf$Hugo_Symbol)),ncol = length(unique(maf$Tumor_Sample_Barcode)),dimnames = list(unique(maf$Hugo_Symbol),unique(maf$Tumor_Sample_Barcode)))
for (i in colnames(mut.binary)) {
  tmp <- maf[which(maf$Tumor_Sample_Barcode == i),]
  
  # 仅考虑如下非同义突变
  # Consider only these non-synonymous mutations
  tmp <- tmp[which(tmp$Variant_Classification %in% c("Frame_Shift_Del", "Frame_Shift_Ins", "Splice_Site", "Translation_Start_Site","Nonsense_Mutation", "Nonstop_Mutation", "In_Frame_Del","In_Frame_Ins", "Missense_Mutation")),]
  for (j in tmp$Hugo_Symbol)
    mut.binary[j,i] <- 1
}
mut.binary <- as.data.frame(mut.binary)#; rownames(mut.binary) <- toupper(rownames(mut.binary))

write.table(mut.binary,"data/002-binary_mutation_matrix_two_genes.txt.gz",sep = "\t",row.names = T,col.names = NA,quote = F)

tmp <- as.data.frame(t(mut.binary))
print(fisher.test(table(tmp$TP53,tmp$ZMAT3)))

print(fisher.test(table(tmp$TP53,tmp$ZMAT3),alternative = "less"))

maf <- read.maf("data/003-easy_input_two_genes.txt.gz")
pdf("oncoprint_two_genes.pdf", width = 10,height = 3)
oncoplot(maf,
         drawColBar = F,
         drawRowBar = F,
         titleFontSize = 1.2,
         #titleText = "UCEC",
         legendFontSize = 1)
invisible(dev.off())

mutMat <- read.table("data/001-easy_input_multiple_genes.txt.gz",sep = "\t",row.names = 1,check.names = F,stringsAsFactors = F,header = T) 

# 初始化结果
# Initialize results
res <- NULL 

for(i in 1:ncol(mutMat)){ 
  for(j in i:ncol(mutMat)){
    # 构建2x2列联表
    # Create 2x2 contingency table
    tab <- table(mutMat[,i], mutMat[,j]) 
    if(i!=j){
      # 使用双边费谢尔精确检验
      # Two-sided Fisher's exact test
      f <- fisher.test(tab)
      # 处理当2x2列联表存在有0元素的情况
      # Handle tables with zero counts
      if(f$estimate == 0) { 
        # 当双侧列联表OR估计值为0时，表明可能为“竞争”, 因此采用单侧“less”重新计算OR值和P值
        # When the odds ratio (OR) estimate equals 0 in a two-way contingency table analysis, this suggests potential "mutual exclusivity" (competitive relationship), thus necessitating recalculation using a one-sided "less" alternative hypothesis test to obtain valid OR and p-value estimates.
        f <- fisher.test(tab,alternative = "less") # 
        # 所构建的结果表格包括以下内容
        # The constructed results table contains the following components
        res <- rbind.data.frame(res,cbind.data.frame(geneA=colnames(mutMat)[i], 
                                                     geneB=colnames(mutMat)[j], 
                                                     Neither=tab[1,1], 
                                                     AnotB=tab[2,1], 
                                                     BnotA=tab[1,2], 
                                                     Both=tab[2,2], 
                                                     oddsRatio=f$estimate, 
                                                     pvalue=fisher.test(tab,alternative = "less")$p.value), 
                                stringsAsFactors = F)
      } else {
        if(is.infinite(f$estimate)) { 
          # 如果双侧检验出现无穷值，表明2x2列联表中存在0元素, 对表格元素+1以便估计OR值
          # If the two-sided test yields infinite values, this indicates the presence of zero cells in the 2×2 contingency table. We therefore apply a pseudocount adjustment (adding 1 to all cells) to enable odds ratio (OR) estimation.
          f <- fisher.test(tab + 1)  
          if(log(f$estimate) > 0) { 
            # 此时若OR值>1，测表明可能“共生”, 重新采用单侧“greater”检验
            # When the odds ratio (OR) exceeds 1, this indicates potential "co-occurrence" (cooperative relationship), prompting the use of a one-sided "greater" alternative hypothesis test.
            f <- fisher.test(tab + 1,alternative = "greater")  
            res <- rbind.data.frame(res,cbind.data.frame(geneA=colnames(mutMat)[i],
                                                         geneB=colnames(mutMat)[j],
                                                         Neither=tab[1,1],
                                                         AnotB=tab[2,1],
                                                         BnotA=tab[1,2],
                                                         Both=tab[2,2],
                                                         oddsRatio=f$estimate,
                                                         pvalue=fisher.test(tab,alternative = "greater")$p.value),
                                    stringsAsFactors = F)
          } else{ 
            # 此时若OR值<1，测表明可能“竞争”, 重新采用单侧“less”检验
            # When the odds ratio (OR) is less than 1, this suggests potential "mutual exclusivity" (competitive relationship), and thus we apply the one-sided "less" alternative hypothesis test.
            f <- fisher.test(tab + 1,alternative = "less")  
            res <- rbind.data.frame(res,cbind.data.frame(geneA=colnames(mutMat)[i],
                                                         geneB=colnames(mutMat)[j],
                                                         Neither=tab[1,1],
                                                         AnotB=tab[2,1],
                                                         BnotA=tab[1,2],
                                                         Both=tab[2,2],
                                                         oddsRatio=f$estimate,
                                                         pvalue=fisher.test(tab,alternative = "less")$p.value),
                                    stringsAsFactors = F)
          }
          
        } else { 
          # 若不存在0原则，则无无穷之，如下计算
          # If no zero values exist in the contingency table (thus avoiding infinite odds ratios), the calculation proceeds as follows.
          if(log(f$estimate) > 0) {
            f <- fisher.test(tab,alternative = "greater")
          } else{f <- fisher.test(tab,alternative = "less")}
          res <- rbind.data.frame(res,cbind.data.frame(geneA=colnames(mutMat)[i],
                                                       geneB=colnames(mutMat)[j],
                                                       Neither=tab[1,1],
                                                       AnotB=tab[2,1],
                                                       BnotA=tab[1,2],
                                                       Both=tab[2,2],
                                                       oddsRatio=f$estimate,
                                                       pvalue=f$p.value),
                                  stringsAsFactors = F)
        }   
      }
    }
  }
}

# 结果后处理
# Post-processing
res <- as.data.frame(res)
res$Tendency <- ifelse(as.numeric(res$oddsRatio) > 1,"Co-occurrence","Mutual-exclusivity")

# 设置基因顺序
# Set gene order
res$geneA <- factor(res$geneA,levels=c("MLL2","FGFR3","MLL3","KDM6A","ZFP36L1","STAG2","CRIPAK","ARID1A","TP53","GANAB")) 
res$geneB <- factor(res$geneB,levels=c("MLL2","FGFR3","MLL3","KDM6A","ZFP36L1","STAG2","CRIPAK","ARID1A","TP53","GANAB"))
res$oddsRatio <- as.numeric(as.character(res$oddsRatio))

# 对数转换 (有OR值可能很大，因此取对数，但有可能存在OR值为0，因此加上0.1)
# Log transform (Since odds ratios (OR) can be very large, we apply logarithmic transformation. However, to handle cases where OR equals zero, we add a small constant (0.1) before log transformation.)
res$log2OR <- log2(as.numeric(as.character(res$oddsRatio))+0.1) 

res$pvalue <- as.numeric(as.character(res$pvalue))

# 添加显著性标记
# Add significance stars
res$stars <- cut(res$pvalue, breaks=c(-Inf, 0.001, 0.01, 0.05, 0.1, Inf), label=c("***", "**", "*", ".","")) 
write.table(res,"data/004-mutual_exclusivity_multiple_genes.txt.gz",sep = "\t",row.names = F)

p <- ggplot(res, aes(geneA, geneB)) + 
  geom_tile(aes(fill = log2OR),colour = "white") + 
  scale_fill_gradient2(low = "darkblue",mid = "grey80",
                       high = "darkred",midpoint=0) + 
  geom_text(aes(label=stars), color="white", size=5) + 
  theme_classic()+
  theme(axis.text.x = element_text(angle = 45, hjust = 1, colour = "black"),
        axis.title = element_blank())
p
ggsave("mutual_exclusivity_multiple_genes.pdf",width = 5,height = 5)