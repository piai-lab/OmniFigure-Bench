# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(ggplot2) #用于画图 #For drawing
library(dplyr) #用于数据处理 #For data processing
Sys.setenv(LANGUAGE = "en") #显示英文报错信息 #Display English error message
options(stringsAsFactors = FALSE) #禁止chr转成factor #Prohibit chr from being converted to factor

Glycan <- read.table("data/001-easy_input_node.txt.gz", sep = "\t", head=T)
head(Glycan)
dim(Glycan)

protein <- read.table("data/002-easy_input_group.txt.gz",head=T)
head(protein)
dim(protein)

Glycan$angle <- ifelse(Glycan$Node < 60,
                       75-(150/58*(Glycan$Node-1)),
                       75-(150/58*(Glycan$Node-1))-30)

Glycan$G.x <- cos(Glycan$angle*pi/180.0)*(nrow(protein)/2)
Glycan$G.y <- sin(Glycan$angle*pi/180.0)*(nrow(protein)/2)
head(Glycan)

# 取Gly.clu列
# Get the Gly.clu column
curve <- Glycan[,3, drop=F]

curve$x.start <- Glycan$G.x*1.1
curve$x.end <- Glycan$G.x*1.15
curve$y.start <- Glycan$G.y*1.1
curve$y.end <- Glycan$G.y*1.15

# 给弧线之间留个空隙，根据自己的数据调整数量吧
# Leave a gap between the arcs and adjust the number according to your own data
curve <- curve[-c(9:10, #9是第一类Paucimannose的数量，以此类推
#9 is the number of first-class Paucimannose, and so on
                  45:46,73:74,107:108),]
head(curve)

protein.pos <- protein[,1:2]
protein.pos <- arrange(protein.pos, Count)

protein.pos$P.x <- 0
protein.pos$P.y <- seq(floor(nrow(protein)/2),-floor(nrow(protein)/2))

protein.pos$cluster <- ifelse(protein.pos$Count < 4, protein.pos$Count, ifelse(protein.pos$Count < 6, "4", "5"))

head(protein.pos)

connect <- protein[,c(1,3)]
Gly.name <- strsplit(as.character(connect[,2]),split=";")
connect.count <- sapply(Gly.name,length)
connection <- data.frame(Protein=rep(connect$Protein,connect.count),Glycan=unlist(Gly.name))

all <- merge(connection,Glycan,by="Glycan")
all1 <- merge(all,protein.pos,by="Protein")
all1$seg.clu <- ifelse(all1$Glycan=="HexNAc(2)Hex(6)Phospho(1)","zz",all1$Gly.clu)
head(all1)

# 自定义颜色
# Custom color
cols <- c("royalblue4","gray80","seagreen3","powderblue","steelblue","goldenrod1")
fills <- c("#FFFFD4","#FEE391","#FEC44F","#FE9929","#D95F0E")
# 查看颜色
# View colors
library(scales)
show_col(cols)
show_col(fills)

# 画点
# Draw points
p <- ggplot(all1) +
  geom_point(aes(G.x,G.y,color=Gly.clu))
p

# 画连线
# Draw lines
p1 <- p + 
  geom_segment(aes(x=G.x,y=G.y,xend=P.x,yend=P.y,color=seg.clu),alpha=0.1)
p1

# 画矩形
# Draw rectangles
p2 <- p1 + 
  geom_rect(aes(xmin=-15,xmax=15,ymin=P.y,ymax=P.y+1,fill=cluster)) +
  geom_rect(aes(xmin=500,xmax=530,ymin=P.y,ymax=P.y+1,fill=cluster))
p2 

# 画弧线
# Draw an arc
p3 <- p2 + 
  geom_segment(data=curve,aes(x=x.start,xend=x.end,y=y.start,yend=y.end,color=Gly.clu),size=5)
p3

# 清空背景和坐标轴
# Clear background and coordinate axes
p4 <- p3 +
  theme_minimal() +
  theme(
    legend.position = "none",
    axis.text = element_blank(),
    axis.title = element_blank(),
    panel.grid = element_blank()
    )  
p4

# 用自定义颜色填充和画线
# Fill and draw lines with custom colors
p5 <- p4 +
  scale_color_manual(values=cols) +
  scale_fill_manual(values=fills)
p5

# 输出到文件
# Output to file
pdf(file="target.pdf", height=5, width=5.5)
 p5
dev.off()