# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
library("survival") # survival analysis
library("survminer") # survival curve plotting

Sys.setenv(LANGUAGE = "en") #显示英文报错信息 display English error messages
options(stringsAsFactors = FALSE) #禁止chr转成factor prohibit the conversion of chr to factor

svData<-read.delim(file="data/001-not_easy_input.txt.gz",header=T,as.is=T)
head(svData)

svData$Expression <- NA
svData$Expression[!is.na(svData$PD.L1.protein.high.expression)] <- "high"
svData$Expression[is.na(svData$PD.L1.protein.high.expression)] <- "low"
svData$Status <- 1+(!is.na(svData$PD.L1.protein.high.expression|svData$PD.L1.protein.low.expression))
head(svData[,c(1,4,5)])
write.table(svData[,c(1,4,5)],file="data/002-easy_input_2.txt.gz",sep = "\t",col.names = T,row.names = F,quote = F)

svData$Expression[35:55] <- "med"
write.table(svData[,c(1,4,5)],file="data/003-easy_input_3.txt.gz",sep = "\t",col.names = T,row.names = F,quote = F)

svData <- read.table("data/002-easy_input_2.txt.gz", header = T, as.is = T)
head(svData)
unique(svData$Expression)

svData$Expression <- factor(svData$Expression, levels = c("high","low"))

# 这里用默认参数做回归
# 如果想先判断符合哪种分布再选择合适的方法回归，我们再实现吧。
# Here the regression is done with default parameters
# If you want to determine which distribution is met before choosing the appropriate method of regression, let's crowdsource it again.
fit <- survfit(Surv(Months, Status) ~ Expression, data = svData)

#先用默认参数画，用于校对后面画的图
#Drawing with default parameters first is used to proofread the diagrams drawn later on
ggsurvplot(fit)

#不画置信区间
#No confidence intervals are drawn
ggsurvplot(fit, pval = TRUE,linetype = c("solid", "dashed"), #线的类型 type of line
           palette = c("red","blue"),#线的颜色 color of line
           legend.title="",legend=c(0.7,0.9),#图例的位置 location of legend
           legend.labs=c("High-expression","Low-expression"),
           conf.int = F) #不显示置信区间 confidence intervals are not shown
ggsave(file="survivalcurve_2.pdf", width = 4, height = 4)

#画置信区间
#Draw confidence intervals
pdf("survivalcurve_2_table.pdf", width = 6, height = 5)
ggsurvplot(fit, pval = TRUE, linetype = "solid", #都画实线 draw solid lines
           palette = c("red","blue"),
           legend.title="",legend=c(0.7,0.9),
           legend.labs=c("High-expression","Low-expression"),
           
           # 画表格 
           # draw a table
           risk.table = TRUE,
           tables.height = 0.2,
           tables.theme = theme_cleantable(),

           conf.int = T,#显示置信区间 show confidence intervals
           conf.int.style="ribbon",#展示方式 display mode
           conf.int.alpha=0.1)#透明度 transparency
dev.off()

svData <- read.table("data/003-easy_input_3.txt.gz", header = T, as.is = T)
head(svData)
unique(svData$Expression)

svData$Expression <- factor(svData$Expression, levels = c("high","med","low"))

fit <- survfit(Surv(Months, Status) ~ Expression, data = svData)

#先用默认参数画，用于校对后面画的图
#Drawing with default parameters first is used to proofread the diagrams drawn later on
ggsurvplot(fit)

#不画置信区间
#No confidence intervals are drawn
ggsurvplot(fit, pval = TRUE,linetype = c("solid", "solid", "solid"), #线的类型 type of line
           palette = c("red","navy","darkgreen"),#线的颜色 color of line
           legend.title="",legend=c(0.7,0.9), #图例的位置 location of legend
           legend.labs=c("High-expression", "med-expression", "low-expression"),
           conf.int = F) #不显示置信区间 confidence intervals are not shown
ggsave(file="survivalcurve_3.pdf", width = 4, height = 4)

#画置信区间
#Draw confidence intervals
pdf("survivalcurve_3_table.pdf", width = 7, height = 6)
ggsurvplot(fit, pval = TRUE, linetype = "solid", #都画成实线 draw solid lines
           palette = c("red","navy","darkgreen"),
           legend.title="",legend=c(0.8,0.9),
           legend.labs=c("High-expression","med-expression", "low-expression"),
           
           # 画表格
           # draw a table
           risk.table = TRUE,
           tables.height = 0.3,
           tables.theme = theme_cleantable(),

           conf.int = T,#显示置信区间 show confidence intervals
           conf.int.style="ribbon",#展示方式 display mode
           conf.int.alpha=0.1)#透明度 transparency
dev.off()