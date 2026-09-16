# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(ggplot2)
library(cowplot)
Sys.setenv(LANGUAGE = "en") #显示英文报错信息
options(stringsAsFactors = FALSE) #禁止chr转成factor

# 读入bedgraph
# Read the bedgraph
ebf0 <- read.table("data/001-0_EBF1_Igll1.bedgraph.gz",head=F)
head(ebf0)
ebf24 <- read.table("data/002-24_EBF1_Igll1.bedgraph.gz",head=F)
ebf72 <- read.table("data/003-72_EBF1_Igll1.bedgraph.gz",head=F)
ebf_prob <- read.table("data/004-proB_EBF1_Igll1.bedgraph.gz",head=F)

# 读入exon信息，用于画基因结构
# Read exon information for drawing the gene structure
gene <- read.table("data/005-Igll1.gene.txt.gz",head=F)
head(gene)

# 自定义主题
# Custom theme
gene_axis_theme <- theme(
		axis.text.x=element_blank(),
		axis.ticks.x=element_blank(),
		axis.line.x=element_blank(),
		axis.text.y=element_blank(),
		axis.ticks.y=element_blank(),
		axis.line.y=element_blank()
)

track_axis_theme <- theme(
		axis.text.x=element_blank(),
		axis.ticks.x=element_blank(),
		axis.line.x=element_blank()
)

# 开始画每一个track
# Start drawing each track
pe0 <- ggplot(ebf0)+
		geom_line(aes((V2+V3)/2,V4),color="#D95F02")+
		geom_area(aes((V2+V3)/2,V4),fill="#D95F02",alpha=.5)+
		theme_classic()+
		labs(x="",y="")+
		coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,170))+
		track_axis_theme

pe1 <- ggplot(ebf24)+
		geom_line(aes((V2+V3)/2,V4),color="#D95F02")+
		geom_area(aes((V2+V3)/2,V4),fill="#D95F02",alpha=.5)+
		theme_classic()+
		labs(x="",y="")+
		coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,170))+
		track_axis_theme


pe2 <- ggplot(ebf72)+
		geom_line(aes((V2+V3)/2,V4),color="#D95F02")+
		geom_area(aes((V2+V3)/2,V4),fill="#D95F02",alpha=.5)+
		theme_classic()+
		labs(x="",y="")+
		coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,170))+
		track_axis_theme


pe3 <- ggplot(ebf_prob)+
		geom_line(aes((V2+V3)/2,V4),color="#D95F02")+
		geom_area(aes((V2+V3)/2,V4),fill="#D95F02",alpha=.5)+
		theme_classic()+
		labs(x="",y="")+
		coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,170))+
		track_axis_theme

# 画基因结构
# 16860674,16863985两个数字来自于转录本的起始和终止。
# 箭头的方向是负向
# Draw the gene structure
# The numbers 16860674 and 16863985 are from the start and end of the transcript.
# Arrow direction is negative
arrow <- data.frame(x=seq(16860674,16863985,length.out=4)[1:3])
peg <- ggplot()+
		geom_segment(data=arrow,aes(x=16863985,xend=x,y=0,yend=0),
		arrow = arrow(),color="#7570B3")+
		geom_rect(data=gene,aes(xmin=V1,xmax=V2,ymin=-1,ymax=1),
		color="#7570B3",fill="#7570B3",alpha=0.5)+
		coord_cartesian(xlim=c(16858001,16868347))+
		theme_classic()+
		labs(x="",y="")+
		gene_axis_theme

plot_grid(pe0,pe1,pe2,pe3,peg,
          ncol=1,align="v",rel_heights=c(1,1,1,1,0.34))
ggsave("ggplot2Gviz_1col.pdf", width = 4, height = 10)

at0 <- read.table("data/006-0_ATAC_Igll1.bedgraph.gz",head=F)
at24 <- read.table("data/007-24_ATAC_Igll1.bedgraph.gz",head=F)
at72 <- read.table("data/008-72_ATAC_Igll1.bedgraph.gz",head=F)
at_prob <- read.table("data/009-proB_ATAC_Igll1.bedgraph.gz",head=F)

pa0 <- ggplot(at0)+
        geom_line(aes((V2+V3)/2,V4),color="#1B9E77")+
        geom_area(aes((V2+V3)/2,V4),fill="#1B9E77",alpha=.5)+
        theme_classic()+
        labs(x="",y="")+
        coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,50))+
        track_axis_theme

pa1 <- ggplot(at24)+
        geom_line(aes((V2+V3)/2,V4),color="#1B9E77")+
        geom_area(aes((V2+V3)/2,V4),fill="#1B9E77",alpha=.5)+
        theme_classic()+
        labs(x="",y="")+
        coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,50))+
        track_axis_theme

pa2 <- ggplot(at72)+
        geom_line(aes((V2+V3)/2,V4),color="#1B9E77")+                                         
        geom_area(aes((V2+V3)/2,V4),fill="#1B9E77",alpha=.5)+
        theme_classic()+
        labs(x="",y="")+
        coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,50))+
        track_axis_theme

pa3 <- ggplot(at_prob)+
        geom_line(aes((V2+V3)/2,V4),color="#1B9E77")+
        geom_area(aes((V2+V3)/2,V4),fill="#1B9E77",alpha=.5)+
        theme_classic()+
        labs(x="",y="")+
        coord_cartesian(xlim=c(16858001,16868347),ylim=c(0,50))+
        track_axis_theme

# 拼图
# Merge figure
plot_grid(pe0,pa0,pe1,pa1,pe2,pa2,pe3,pa3,peg,peg,
          ncol=2, align="v",
          rel_heights=c(1,1,1,1,0.34))
ggsave("ggplot2Gviz_2col.pdf")