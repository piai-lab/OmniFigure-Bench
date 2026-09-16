# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
# 加载所需的R包
# Load required R packages
library(plyr)     # 用于数据操作和汇总的包 # For data manipulation and summarization
library(ggplot2)  # 用于数据可视化的包 # For data visualization
library(cowplot)  # 用于将多个图拼接成一个图的包 # For combining multiple plots into one
# 显示英文报错信息
# Show English error messages
Sys.setenv(LANGUAGE = "en") 

# 禁止chr转成factor
# Prevent character-to-factor conversion
options(stringsAsFactors = FALSE) 

source("install_dependencies.R")
specmod<-read.csv("data/001-pink.csv.gz",row.names = 1)[1:30,]
t<-data.frame(tp=1:5,tpm_mean = log2(c(mean(as.matrix(specmod[,1:4])),mean(as.matrix(specmod[,5:8])),mean(as.matrix(specmod[,9:12])),mean(as.matrix(specmod[,13:16])),mean(as.matrix(specmod[,17:20])))))
head(t)

ggplot(t,aes(x = tp,y = tpm_mean)) +
  geom_smooth(color="black") + #拟合曲线的颜色 color of the fitted curve
  labs(x = "Days after injury", y = "Expression Level", title = "black") + 
  theme_bw() + #去除背景色 remove background color
  theme(panel.grid =element_blank()) + #去除网格线 remove gridlines
  theme(panel.border = element_blank()) + #去除外层边框 remove outer border
  theme(axis.line = element_line(colour = "grey")) + #坐标轴画成灰色 coordinate axes are drawn in gray
  theme(axis.ticks = element_blank()) + #取掉坐标轴上的刻度线 remove the scale from the axes
  geom_hline(yintercept = t$tpm_mean[1],linetype="dashed") #在第一个时间点处画虚线 draw a dotted line at the first time point

fnames<-Sys.glob("*.csv")
fnames
fdataset<-lapply(fnames,read.csv)
names(fdataset) <- fnames

result <- ldply(fdataset, data.frame)
head(result)
df<-result[,2:22]
df$module<-unlist(strsplit(result$.id,split = ".csv"))
row.names(df)<-df$X
df1<-df[2:22]

plist=list()
tag = 0
for (mod in unique(df1$module)){
  tag = tag + 1
  specmod <- df1[df1$module == mod,]
  t<-data.frame(tp=1:5,tpm_mean = log2( c(mean(as.matrix(specmod[1:30,1:4])),mean(as.matrix(specmod[1:30,5:8])),mean(as.matrix(specmod[1:30,9:12])),mean(as.matrix(specmod[1:30,13:16])),mean(as.matrix(specmod[1:30,17:20])))))
  plist[[tag]]<-ggplot(t,aes(x = tp, y = tpm_mean)) +
  geom_smooth(color = mod) + #拟合曲线的颜色 color of the fitted curve
  labs(x = "Days after injury", y = "Expression Level", title = mod) + 
  theme_bw() + #去除背景色 remove background color
  theme(panel.grid =element_blank()) + #去除网格线 remove gridlines
  theme(panel.border = element_blank()) + #去除外层边框 remove outer border
  theme(axis.line = element_line(colour = "grey")) + #坐标轴画成灰色 coordinate axes are drawn in gray
  theme(axis.ticks = element_blank()) + #取掉坐标轴上的刻度线 remove the scale from the axes
  geom_hline(yintercept = t$tpm_mean[1],linetype="dashed") #在第一个时间点处画虚线 draw a dotted line at the first time point
}

plot_grid(plotlist=plist, ncol=2)
ggsave(file="myfitting.pdf")