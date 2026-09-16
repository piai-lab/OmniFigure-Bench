# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
df<-read.csv("data/001-easy_input1.csv.gz")
head(df)

#按照score排序
#sort by score
df<-df[order(df$score,decreasing = T),]
df$index<-seq(1,nrow(df))
head(df)

library(ggplot2)
p<-ggplot(df,aes(x=index,y=score,fill=ID)) + 
  geom_bar(stat = 'identity',width = 0.8) + 
  scale_fill_brewer(type = "Qualitative", palette = "Paired") + #bar的颜色 color of bar
  
  scale_y_continuous(breaks=seq(-100, 100, 10), #y轴刻度 y-axis scale
                     expand = c(0,0)) + #上下都不留空 there's no space between the top and the bottom
  scale_x_discrete(expand = expand_scale(mult = c(0.01,0))) + #左边留空，右边到头 leave the left side blank, the right side goes to the end

  #画3条横线
  #draw 3 horizontal lines
  geom_hline(yintercept = c(-30,0,20), 
             linetype = 5, #画虚线 draw a dotted line
             size = 0.3) + #线的粗细 thickness of line
  
  #其他主题
  #other themes
  labs(x = "", y = "Maximum Change in Tumor Size (%)", 
       title = "A Maximum Change in Tumor Size, According to Tumor Type") +
  theme_bw() + #去除背景色 remove background color
  theme(panel.grid =element_blank()) + #去除网格线 remove gridlines
  theme(panel.border = element_blank()) + #去除外层边框 remove outer border
  theme(axis.line = element_line(colour = "black")) + #沿坐标轴显示直线 display lines along the axes
  theme(axis.line.x = element_blank(), axis.ticks.x = element_blank(), axis.text.x = element_blank()) + #去除x轴 remove x-axis
  
  #图例
  #legend
  guides(fill = guide_legend(ncol = 5,title = NULL)) + #图例分5列 legend divided into 5 columns
  scale_size(range=c(5,20)) +
  theme(legend.background = element_blank(), #移除整体边框 remove overall border
        #图例的左下角置于绘图区域的左下角
        #the lower left corner of the legend is placed in the lower left corner of the drawing area
        legend.position=c(0,0),legend.justification = c(0,0)) 
        #改用下面这行，图例就会位于顶部 change to the following line and the legend will be at the top
        #legend.position="top")
p
#保存到PDF文件
#save to PDF file
ggsave("CancerBar.pdf",width = 8,height = 5)

#设置坐标轴范围，最大值设为50，以适应大多数数据
#set the axis range to a maximum of 50 to accommodate most data.
p<-p + coord_cartesian(ylim = c(-90,50)) + #y轴范围，根据实际情况调整 y-axis range, adjust according to actual condition
  #添加数据标签 
  #add data labels 
  geom_text(data = subset(df, score > 50),
            aes(index, 48,label=round(score))) + #在超过50的bar上标出实际数据 labeling of actual data on bar over 50
  geom_text(data = subset(df, index == 3),
            aes(index, score + 1,label = "*")) + #作者的特殊标记 author's special marks
  geom_text(data = subset(df, index == nrow(df)),
            aes(index, score - 3, label = "T"))  #作者的特殊标记 author's special marks
p

#保存到PDF文件
#save to PDF file
ggsave("CancerBar_label.pdf",width = 8,height = 5)