# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(tidyverse) # 数据整理 | Data processing
library(ggplot2) # 绘图 Plotting
Sys.setenv(LANGUAGE = "en") #显示英文报错信息  # Display an English error message
options(stringsAsFactors = FALSE) #禁止chr转成factor  # prohibit chr from being converted to factor

input1 <- read.table("data/001-easy_input1.txt.gz",head=T)
input1[1:3, 1:3]
input2 <- read.table("data/002-easy_input2.txt.gz",head=T)
input2[1:3, 1:3]

cor.value <- rep(1, nrow(input1))
p.value <- rep(1, nrow(input1))
fdr <- rep(1, nrow(input1))

# 通过循环每一行计算相关系数和pvalue
# Calculate the correlation coefficient and pvalue by looping through each row
for (i in 1:nrow(input1)){
    input1.value <- input1[i,-1] %>% as.numeric()
    input2.value <- input2[i,-1] %>% as.numeric() 
    cor.value[i] <- cor.test(input1.value,input2.value)$estimate
    p.value[i] <- cor.test(input1.value,input2.value)$p.value
    }

# 校正pvalue
# Correct pvalue
fdr <- p.adjust(p.value, method="fdr") 

cor_result <- data.frame(
    group=input1$group,
    cor=cor.value,
    p.value=p.value,
    fdr=fdr
    )
head(cor_result)

# 把相关性分析结果输出到文件
# Output the correlation analysis results to a file
write.csv(cor_result, "data/003-cor_output.csv.gz", quote = F, row.names = F)

# 行变列 Row to Column
# Row to Column
input1_long <- input1 %>% pivot_longer(-"group",names_to="Time",values_to="input1")
input2_long <- input2 %>% pivot_longer(-"group",names_to="Time",values_to="input2")
data <- inner_join(input1_long,input2_long)
head(data)

# 计算总体的fdr(q)
# Calculate the overall fdr(q)
cor.value <- cor.test(data$input1,data$input2)$estimate
p.value <- cor.test(data$input1,data$input2)$p.value
fdr <- p.adjust(p.value, method="fdr") 
fdr

# 把fdr写成图中展示的格式
# Write fdr in the format shown in the figure
eq <- substitute(~~italic(q)~"="~r, list(r = format(round(fdr, 4),nsmall= 4)))
q <- as.character(as.expression(eq))

# 把q值写在图上的位置，需根据你自己的数据灵活调整
# The position where you write the q value on the graph needs to be flexibly adjusted according to your own data
x <- max(data$input1)*(0.93)
y <- max(data$input2)*(1.1)

ggplot(data) +
  geom_point(aes(input1,input2,color=group)) +
  geom_smooth(aes(input1,input2,color=group,group=group), method='lm') +
  theme_bw() + 
  theme(panel.grid = element_blank()) + #去除网格线  # Remove grid lines
  annotate("text", x = x, y = y, label = q, parse = TRUE)

# 把q值写在图上的位置，需根据你自己的数据灵活调整
# The position where you write the q value on the graph needs to be flexibly adjusted according to your own data
x <- log(max(data$input1))*(0.93)
y <- log(max(data$input2))*(1.1)

ggplot(data) +
  geom_point(aes(log(input1+1),log(input2+1),color=group)) +
  geom_smooth(aes(log(input1+1),log(input2+1),color=group,group=group),method='lm',se=F) +
  theme_bw() +
  theme(panel.grid = element_blank()) + #去除网格线  # Remove grid lines
  annotate("text", x = x, y = y, label = q, parse = TRUE)

ggsave("multiCorrelation_all.pdf", width = 8, height = 6)

cor_top5 <- cor_result %>% arrange(fdr) %>% head(n=5) 
group_top5 <- cor_top5[,1] %>% as.character()
data_top5 <- data[data$group %in% group_top5,]
head(data_top5)
# 把top5 groups输出到文件
# Output top5 groups to a file
write.csv(data_top5, "data/004-top5_group.csv.gz", quote = F, row.names = F)

# 计算Top5总体的fdr(q)
# Calculate the fdr(q) of the Top5 populations
cor.value <- cor.test(data_top5$input1,data_top5$input2)$estimate
p.value <- cor.test(data_top5$input1,data_top5$input2)$p.value
fdr <- p.adjust(p.value, method="fdr") 
fdr

# 把fdr写成图中展示的格式
# Write fdr in the format shown in the figure
eq <- substitute(~~italic(q)~"="~r, list(r = format(round(fdr, 4),nsmall= 4)))
q <- as.character(as.expression(eq))

# 把q值写在图上的位置，需根据你自己的数据灵活调整
# The position where you write the q value on the graph needs to be flexibly adjusted according to your own data
x <- log(max(data$input1))*(0.7)
y <- log(max(data$input2))*(1.1)

ggplot(data_top5) +
    geom_point(aes(log(input1+1),log(input2+1),fill=group),shape=21,size=4) +
    geom_smooth(aes(log(input1+1),log(input2+1),color=group,group=group),
                se=F, #如果想画出confidence interval就删掉这个参数  #If you want to draw the confidence interval, delete this parameter
                method='lm') +
    scale_fill_brewer(palette="Dark2") + #点的配色  # Color matching of dots
    scale_color_brewer(palette="Dark2") + #线的配色  # Color matching of the line
    theme_bw() +
    theme(panel.grid = element_blank()) + #去除网格线  # Remove grid lines
    labs(x="Log(input1 + 1)",y="Log(input2 + 1)") +
    annotate("text", x = x, y = y, label = q, parse = TRUE)

ggsave("multiCorrelation_top5.pdf", width = 8, height = 6)