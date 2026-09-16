# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
Sys.setenv(LANGUAGE = "en") #显示英文报错信息 display English error messages
options(stringsAsFactors = FALSE) #禁止chr转成factor prohibit the conversion of chr to factor

tcga_gtex <- read.csv("data/001-easy_input.csv.gz", row.names = 1, header = T, as.is = F)
head(tcga_gtex)

library(ggpubr)

ylabname <- paste("TP53", "expression")
colnames(tcga_gtex) <- c("Tissues", "Groups", "Gene")

p1 <- ggboxplot(tcga_gtex, x = "Tissues", y = "Gene", fill = 'Groups',
                ylab = ylabname,
                color = "Groups", #两组用不同颜色 two groups use different colors
                palette = "jco", #配色方案 color scheme
                ggtheme = theme_minimal())
p1

# 画box的同时画散点
# draw the box while drawing the scatter points
p2 <- ggboxplot(tcga_gtex, x = "Tissues", y = "Gene", fill = 'Groups',
                ylab = ylabname,
                color = "Groups", 
                palette = "jco", 
                add = "jitter", #加散点 add scatter points
                #shape = "Groups", #两组散点用不同形状 two sets of scatter points use different shapes
                ggtheme = theme_minimal())
p2

# 标注p value
# mark p value
anno_df <- compare_means(Gene ~ Groups, group.by = "Tissues", data = tcga_gtex,
                         #这里是两组对比，用wilcox.test或t.test
                         #here are two sets of comparisons, using wilcox.test or t.test
                         method = "wilcox.test", 
                         #如果多组对比就用下面这行，kruskal.test或anova
                         #if you want to compare multiple groups, use the following line, kruskal.test or anova
                         #method = "kruskal.test", 
                         p.adjust.method = "holm") #
head(anno_df)

p3 <- p2 + 
  stat_pvalue_manual(anno_df, x = "Tissues", y.position = 15,
                     label = "p.signif", position = position_dodge(0.8))
p3
ggsave("pancancer_ggpubr.pdf", width = 14, height = 5)