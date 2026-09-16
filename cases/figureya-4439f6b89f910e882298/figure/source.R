# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
library(ggplot2) #强大的绘图系统 Powerful plotting system  
library(gtable) # 表格布局工具 Table layout tool  
library(grid) # 网格布局工具 Grid layout tool  

Sys.setenv(LANGUAGE = "en") #显示英文报错信息 display English error messages
options(stringsAsFactors = FALSE) #禁止chr转成factor prohibit the conversion of chr to factor

## 两个坐标轴的颜色
## the color of the two axes
s1Colour="#6B9EC2"
s2Colour="#EE861A"

## xlab
xtitle="mRNA expression"
## ylab
ylefttitle="miRNA"
yrighttitle="cg10586317"

##Aspect ration of picture，图的宽高比例
AspectRatio = 5/2

inputData <- read.table("data/001-easy_input.txt.gz", header = T)
head(inputData)
#inputData$Y2 <- inputData$Y1 * 0.00001
#所有次坐标轴必须基于主坐标轴的一一对应变换。
#默认右侧Y轴跟左侧Y轴范围是一样的，然而示例数据的Y1和Y2范围差距很大，因此需要用Y1和Y2的数值计算两个Y轴的比例
#All secondary axes must be based on a one-to-one transformation of the primary axes.
#by default, range of the right Y-axis is the same as that of the left Y-axis, however, there is a big difference between the ranges of Y1 and Y2 in the example data, so we need to calculate the ratio of the two Y-axes using the values of Y1 and Y2
(scaleFactor <- max(inputData$Y1) / max(inputData$Y2)) 
#在画右侧Y轴、X和Y2的散点和拟合线时都要用这个比例来换算
#除了用乘法，你还可以用加法
#when drawing the scatter and fitting lines for the right Y-axis, X, and Y2, use this ratio for conversion
#besides multiplication, you can also use addition

#前面参数设置了图的宽高比例，保存在AspectRatio里
#用Y1和Y2的数值换算坐标轴的宽高比，在后面的画图代码coord_fixed中要用到
#the previous parameter sets the aspect ratio of the diagram, which is saved in AspectRatio
#use the values of Y1 and Y2 to convert the aspect ratio of the axes, which will be used later in the drawing code coord_fixed
(ratioValues <- ((max(inputData$X)-min(inputData$X))/(max(inputData$Y1)-min(inputData$Y1))) / AspectRatio)

#写一个计算相关系数的函数，同时写成图中的格式
#write a function that calculates the correlation coefficient while writing it in the format shown in the figure
correlation <- function(data,X,Y){
  #计算相关系数
  #calculate the correlation coefficient
  R <- cor(X,Y,method = "pearson") #或"pearson", "kendall"
  
  #把相关系数写成图中展示的格式
  #write the correlation coefficients in the format shown in the figure
  eq <- substitute(~~italic(R)~"="~r, list(r = format(round(R, 4),nsmall= 4)))
  Req <- as.character(as.expression(eq))
  return(Req)
}

#用上面的函数分别计算mRNA跟miRNA、DNA甲基化之间的相关系数
#calculate the correlation coefficients between mRNA and miRNA and DNA methylation using the function above respectively
(R1cor <- correlation(inputData,inputData$X,inputData$Y1))
(R2cor <- correlation(inputData,inputData$X,inputData$Y2))

p <- ggplot(inputData, aes(x=inputData$X )) + 
  geom_point(aes(y=inputData$Y1), col=s1Colour) + #画X和Y1的散点 draw the scatter of X and Y1
  geom_smooth(aes(x=inputData$X, y=inputData$Y1), 
              method="lm", se=F, col=s1Colour) + #添加线性拟合线 add linear fit line
  
  geom_point(aes(y=(inputData$Y2) * scaleFactor), col=s2Colour) + #画X和Y2的散点 draw the scatter of X and Y2
  geom_smooth(aes(x=inputData$X, y=inputData$Y2 * scaleFactor), 
              method="lm", se=F, colour=s2Colour) + #添加线性拟合线 add linear fit line
  
  scale_y_continuous(name = ylefttitle, 
                     #breaks = c(5000, 10000, 15000, 20000, 25000), #左侧Y轴刻度 left Y-axis scale
                     limits = c(0.1 * scaleFactor, NA), # 通过主轴下限控制右轴从0.1开始
                     sec.axis=sec_axis(trans = ~./scaleFactor, name = yrighttitle)) + #画右侧Y轴 draw the right Y-axis
  coord_fixed(ratio = ratioValues) + #坐标轴的宽高比 aspect ratio of coordinate axes
  
  labs(x=xtitle) + theme_bw() + #去除背景色 remove background color
  theme(panel.grid = element_blank(), #去除网格线 remove gridlines
        axis.title.x = element_text(size=15), #X轴题目字号 X-axis title font size
        axis.text.x = element_text(size=12), #X轴刻度字号 X-axis scale size
        axis.title.y.right = element_text(size=15, color = s2Colour, margin = margin(l = 6)), #右侧Y轴刻度字体的颜色 color of the right y-axis scale font
        axis.text.y.right = element_text(size=12, color = s2Colour), #右侧Y轴title颜色 right Y-axis title color
        axis.title.y.left = element_text(size=15, colour = s1Colour), #左侧Y轴刻度字体的颜色 color of the left Y-axis scale font
        axis.text.y.left = element_text(size=12, color = s1Colour)) #左侧Y轴title颜色 left Y-axis title color
p

# 相关系数在图上的位置，需根据你自己的数据灵活调整
# the position of the correlation coefficient on the graph needs to be adjusted flexibly according to your own data
x <- max(inputData$X)*(0.95)
y <- max(inputData$Y1)*(0.97)
y2 <- max(inputData$Y1)*(0.9)

# 标相关系数
# mark correlation coefficient
p1 <- p + annotate("text", x=x, y=y, label=R1cor, size=5, parse = TRUE, col=s1Colour ) +
  annotate("text", x=x, y=y2, label=R2cor, size=5, parse = TRUE, col=s2Colour ) 
p1

# 保存到文件
# save to file
ggsave("TwoPlotOfLinearRegression.pdf", width = 6, height = 3)

#X和Y1的散点、拟合线、相关系数文字
#X and Y1 scatter, fitting lines, correlation coefficient text
p1 <- ggplot(inputData, aes(x=inputData$X, y=inputData$Y1)) +
  geom_point(col=s1Colour) +
  geom_smooth(aes(x=inputData$X, y=inputData$Y1), method="lm", se=F, col=s1Colour)+
  annotate("text", x=x, y=y , label=R1cor,size=5, parse = TRUE, col=s1Colour ) +
  annotate("text", x=x, y=y2, label=R2cor,size=5, parse = TRUE, col=s2Colour )+
  
  labs(x=xtitle, y=ylefttitle) + theme_bw()+
  theme(panel.grid = element_blank(), #去除网格线 remove gridlines
        axis.title.x = element_text(size=15),
        axis.text.x = element_text(size=12),
        axis.title.y = element_text(size=15, colour = s1Colour),
        axis.text.y = element_text(size=12, color = s1Colour))+
  coord_fixed(ratio = ratioValues)

#X和Y2的散点、拟合线、背景透明
#X and Y2 scatter, fitting lines, background transparency
p2 <- ggplot(inputData, aes(x=inputData$X, y=inputData$Y2)) +
  geom_point(col=s2Colour) + 
  geom_smooth(aes(x=inputData$X, y=inputData$Y2), method="lm", se=F, colour=s2Colour)+

  labs(y=yrighttitle) + theme_bw() +
  scale_y_continuous(limits = c(0.1, NA)) +
  theme(panel.background = element_rect(fill = NA), 
        panel.grid = element_blank(), #去除网格线 remove gridlines
        axis.title.y = element_text(size=15, color = s2Colour),
        axis.text.y = element_text(size=12, color = s2Colour)) +
  coord_fixed(ratio = ratioValues)

#提取plot object，保存到gtable数据结构里
#extract plot object, save to gtable data structure
g1 <- ggplot_gtable(ggplot_build(p1))
g2 <- ggplot_gtable(ggplot_build(p2))

#查看一下提取出的信息长啥样
#view what the extracted information looks like
head(g1$layout)
head(g2$layout)

pdf("TwoPlotOfLinearRegression_plus.pdf", width = 6, height = 3) #想保存到pdf文件，就把这句前的#删掉，同时把最后一句dev.off()前面的#删掉 to save to a pdf file, remove the # before this sentence, and also remove the # before the last sentence dev.off()
grid.newpage()

#画X和Y1的散点、拟合线、相关系数文字
#draw X and Y1 scatter, fitting lines, correlation coefficient text
pp <- c(subset(g1$layout, name == "panel", se = t:r))
g <- gtable_add_grob(g1, g2$grobs[[which(g2$layout$name == "panel")]], pp$t, 
                     pp$l, pp$b, pp$l)
#head(g)
grid.draw(g)

#画X和Y2的散点、拟合线
#draw X and Y2 scatter, fitting lines
ia <- which(g2$layout$name == "axis-l")
ga <- g2$grobs[[ia]]
ax <- ga$children[[2]]

ax$widths <- rev(ax$widths)
ax$grobs <- rev(ax$grobs)

# 把右移刻度数字移到边框外
# move the scale label to the outside of the border
shift_text_x <- function(g, dx){
  if (inherits(g, "text")) {
    if (!is.null(g$x)) g$x <- g$x + dx
    return(g)
  }
  if (!is.null(g$children)) {
    g$children <- lapply(g$children, shift_text_x, dx = dx)
  }
  if (!is.null(g$grobs)) {
    g$grobs <- lapply(g$grobs, shift_text_x, dx = dx)
  }
  return(g)
}
ax <- shift_text_x(ax, unit(7, "mm")) # 微调位置，根据实际情况调整 offset position, adjust according to the actual situation

g <- gtable_add_cols(g, g2$widths[g2$layout[ia, ]$l], length(g$widths) - 1)
grid.draw(g)

#画右侧Y轴刻度标签
#draw the right y-axis scale label
g <- gtable_add_grob(g, ax, pp$t, length(g$widths) - 1, pp$b)
grid.draw(g)

#画右侧Y轴title
#draw the right y-axis title
yLabTitle <- which(g2$layout$name == "ylab-l")
gaYLT <- g2$grobs[[yLabTitle]] 
axYLT <- gaYLT$children[[1]]

axYLT$widths <- rev(axYLT$widths)
axYLT$grobs <- rev(axYLT$grobs)

g <- gtable_add_cols(g, g2$widths[g2$layout[yLabTitle, ]$l], length(g$widths) - 1)
g <- gtable_add_grob(g, axYLT, pp$t, length(g$widths) - 1, pp$b)

grid.draw(g)

dev.off()