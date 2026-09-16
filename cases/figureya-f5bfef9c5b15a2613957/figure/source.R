# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(dplyr) # 数据处理 | Data processing
library(ggplot2) # 画图 | Plotting
library(ggrepel) # 避免标签重叠 | Avoid overlapping labels
library(cowplot) # 拼图 | Plot composition

Sys.setenv(LANGUAGE = "en") #显示英文报错信息 # displays an English error message
options(stringsAsFactors = FALSE) #禁止chr转成factor # prohibit chr from being converted to factor

# 读取数据 # Reading Data
data <- read.table("data/001-easy_input.txt.gz", header = T, row.names = 1)
head(data)
tail(data)

genes_to_showname <- c("gene1", "gene2", "gene3", "gene114", "gene3552")

data$gene_label <- ""
data[genes_to_showname, ]$gene_label <- genes_to_showname

# 设置常用变量，根据自己的数据调整
# Set common variables and adjust them according to your own data
xmin <- -1    # x轴用于数据划分象限最小值
# The X-axis is used for the minimum value of the data partitioning quadrant
xmax <- 1     # x轴用于数据划分象限最大值
# The X-axis is used for the maximum value of the data partitioning quadrant
ymin <- -0.25 # y轴用于数据划分象限最小值
 # The Y-axis is used for the minimum value of the data partitioning quadrant
ymax <- 0.25  # y轴用于数据划分象限最大值
# The Y-axis is used to divide the maximum value of the data quadrant

x_axis_min <- -12  # 画图时x轴最小值 # minimum value on the X-axis when drawing
x_axis_max <- 12   # 画图时x轴最大值 # is the maximum value of the X-axis when plotting
y_axis_min <- -1   # 画图时y轴最小值 # minimum Y-axis when plotting
y_axis_max <- 1    # 画图时y轴最大值  # the maximum value on the Y-axis when plotting

xlab <- "log2(ratio of mRNA)"      # x轴标签名称 # X-axis label name
ylab <- "log2(ratio of protein)"   # y轴标签名称 # Y-axis label name

x_tick_pos <- seq(x_axis_min, x_axis_max, 3)
y_tick_pos <- seq(y_axis_min, y_axis_max, 0.5)

# 点的颜色 
# The color of the dot
point_color <- c("#0003f8", "#00c200", "#f4050b", "#d002ea", "#000000", "#ff7c00", "#710749", "#08048c", "#9b6815") 
names(point_color) <- c("Q1", "Q2", "Q3", "Q4", "Q5", "Q6", "Q7", "Q8", "Q9")

# 数据划分象限
# Data Quadrant Division
data <- data %>% mutate(quadrant = case_when(
    x > xmax & y > ymax ~ "Q1",
    x > xmax & y <= ymax & y > ymin ~ "Q2",
    x > xmax & y <= ymin ~ "Q3",
    x <= xmax & x > xmin & y <= ymin ~ "Q4",
    x <= xmax & x > xmin & y > ymin & y <= ymax ~ "Q5",
    x <= xmax & x > xmin & y > ymax ~ "Q6",
    x <= xmin & y > ymax ~ "Q7",
    x <= xmin & y <= ymax & y > ymin ~ "Q8",
    x <= xmin & y <= ymin ~ "Q9"))
head(data)

# 象限名称准备
# Quadrant Name Preparation
annotate_x <- c(rep(x_axis_max, 3), rep((x_axis_min+x_axis_max)/2, 3), rep(x_axis_min, 3))
annotate_y <- rep(c(y_axis_max, (y_axis_min+y_axis_max)/2, y_axis_min), 3)
annotate_text_color <- c(rep("black", 4), "white", rep("black", 4))  #象限名称颜色 # quadrant name color

# 画图
# Drawing
p <- ggplot(data) + 
    geom_point(aes(x=x, y=y, color=quadrant), size=2) + 
    coord_cartesian(xlim=c(x_axis_min, x_axis_max), 
                    ylim=c(y_axis_min, y_axis_max)) + 
    
    # 画虚线
    # Draw a dotted line
    geom_vline(xintercept=c(xmin, xmax), size=0.3, linetype="dashed") + 
    geom_hline(yintercept=c(ymin, ymax), size=0.3, linetype="dashed") +
    
    # 9个象限的名称
    # Names of the 9 quadrants
    annotate("text", x=annotate_x, y=annotate_y, label=c(1,2,3,6,5,4,7,8,9), color=annotate_text_color) + 
    
    labs(x=xlab, y=ylab) + 
    theme_bw() + 
    theme(legend.position="none", panel.grid=element_blank()) + 
    scale_colour_manual(values=point_color) + 
    scale_x_continuous(breaks=x_tick_pos) +
    scale_y_continuous(breaks=y_tick_pos)
p
ggsave("quadrant.pdf", width = 7, height = 7)

# 是否显示特定基因的名称
# Whether to display the name of a specific gene
if (length(genes_to_showname) > 0) {
    p <- p + 
        geom_text_repel(aes(x=x, y=y, label=gene_label, color = quadrant), 
                        size=5, 
                        box.padding = unit(0.35, "lines"), 
                        point.padding = unit(0.3, "lines"))
}

# 在顶部和右侧添加x和y轴hist图
# Add x and Y-axis hist diagrams at the top and on the right
hist_x <- ggplot(data, aes(x=x)) + 
    geom_histogram(bins=100, 
                   color="black", fill = "#4BB33B") +
    coord_cartesian(xlim=c(x_axis_min, x_axis_max)) +
    theme_bw() + 
    theme(panel.grid=element_blank(), 
          axis.text.x=element_blank(), 
          axis.ticks.x=element_blank(),
          axis.title.x=element_blank()) +
    xlab(NULL)
#hist_x

hist_y <- ggplot(data, aes(x=y)) + 
    geom_histogram(bins=100, 
                   color="black", fill = "#5981CE") +
    coord_flip(xlim=c(y_axis_min, y_axis_max)) + 
    theme_bw() + 
    theme(panel.grid=element_blank(), axis.text.y=element_blank(), axis.ticks.y=element_blank() ,axis.title.y=element_blank()) +
    xlab(NULL)
#hist_y

empty <- ggplot() + theme_void()

# 拼图
# Jigsaw Puzzle
a  <- plot_grid(hist_x, p, ncol=1, rel_heights=c(1,6), align="v")
b  <- plot_grid(empty, hist_y, ncol=1, rel_heights=c(1,6))
p_final <- plot_grid(a, b, rel_widths=c(6,1))
p_final

# 输出pdf
# Output pdf
pdf("quadrant_plus.pdf", height=7, width=7)
print(p_final)
dev.off()