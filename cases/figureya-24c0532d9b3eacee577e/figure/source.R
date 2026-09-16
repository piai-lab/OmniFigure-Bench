# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(survival) # 生存分析 # Survival analysis
library(survminer)# 生存分析 # Survival analysis
library(openxlsx) # 读取数据 # Read the data
library(muhaz)    # 风险评估 # risk assessment
library(dplyr)    # 数据清洗 # Data cleansing
library(ggplot2)  # 绘图 # plot
library(cowplot)  # 拼图 # jigsaw puzzle

# 设置字体
# Set the font
# 施普林格·自然杂志社图片文字要求8号Helvetica or Arial，（https://www.nature.com/documents/aj-artworkguidelines.pdf）
# Springer Nature Magazine Picture text request No. 8 Helvetica or Arial,（https://www.nature.com/documents/aj-artworkguidelines.pdf）

# 对于HTML输出，使用系统字体，不需要extrafont
# For HTML output, use system fonts, no extrafont needed
font_available <- FALSE
default_font <- "Helvetica"
cat("使用系统默认字体:", default_font, " (HTML输出)\n")

Sys.setenv(LANGUAGE = "en") #显示英文报错信息 # error messages are displayed in English
options(stringsAsFactors = FALSE) #禁止chr转成factor # It is forbidden to convert chr into factor

# 加载TCGA pancancer临床数据
# Load TCGA pancancer clinical data
panclin <- read.xlsx(xlsxFile = "data/002-input.xlsx",sheet = 1)
dim(panclin)
panclin[1,] # 查看有哪些列 # See what columns there are

# 选取感兴趣的癌症
# Select the cancer of interest
#panclin <- panclin[panclin$type %in% "ACC", ]

# 按例图的72个月调整生存数据
# Survival data were adjusted for 72 months as shown in the example figure
clin <- panclin %>%
  # 选取想要的列
  # Select the columns you want
  select(.,DFI, DFI.time, 
         gender) %>% # 后面将以性别作为分组，选取gender列，可以替换为其他感兴趣的列名 # The gender column will be grouped later, and the gender column can be replaced with other column names of interest
  
  # 删除没有生存结局和时间的case # Delete cases that don't have a survival ending and time
  filter(!(is.na(.$DFI) | is.na(.$DFI.time))) %>%
  
  mutate(time_month = round(DFI.time/30,digits = 1)) %>%
  mutate(survevent = ifelse(DFI == 1 & time_month <= 72, 1, 0), 
         survmonth = ifelse(time_month <=  72, time_month, 72)) 
dim(clin)

# 保存到文件，便于套用
# Save to a file for easy application
write.csv(clin, "data/001-easy_input.csv.gz", quote = F, row.names = F)

clin <- read.csv("data/001-easy_input.csv.gz")
head(clin)

smoothhazp <- clin %>% 
  group_by(gender) %>% #根据自己的需要修改分组列名 # Modify the group column names as needed
  do(haz = muhaz(times = .$survmonth,delta = .$survevent,
                 min.time = min(.$survmonth[.$survevent==1]),
                 max.time = max(.$survmonth[.$survevent==1]),
                 bw.grid = 7,bw.method = "g",b.cor = "b")) %>%
  do(data.frame(Hazard = .$haz$haz.est, 
                Months = .$haz$est.grid, 
                Subgroup = .$gender))

# 检验一下
# Check it out
maxHaz <- smoothhazp %>% group_by(Subgroup) %>%
    summarise(stratMax=max(Hazard))
print(maxHaz)

# 估算HR
# Estimate HR
maxHaz$stratMax[2]/maxHaz$stratMax[1] 

res.cox <- coxph(Surv(survmonth, survevent) ~ gender, data =  clin)
summary(res.cox)

# 自定义颜色
# Custom colors
orange <- "#EB292A"
blue <- "#2271B4"

p1 <- ggplot(smoothhazp, aes(x=Months, y=Hazard, colour= factor(Subgroup,labels = c("Male","Female")))) +
  geom_line() + ggtitle("Kernel-smoothing hazard function plot")+
  scale_color_manual(values = c(blue, orange)) +
  theme_classic() +
  theme(plot.title = element_text(hjust=-0.1, size=8, vjust=0.2, face = "bold"),
        axis.text = element_text(size=8, colour="black"),
        axis.title = element_text(size=8, colour="black"),
        legend.title = element_blank(),
        legend.position = c(0.8,0.9)) +
  scale_x_continuous(name = "", breaks = seq(0,72,12))

# 如果字体可用，应用字体设置
if (font_available) {
  p1 <- p1 + theme(text = element_text(family = default_font))
}

p1

fit <- survfit(Surv(survmonth, survevent) ~ gender, data = clin)

ggsurv <- ggsurvplot(fit, data = clin, risk.table = TRUE, 
                     legend.title = "",                 # 设置图例标题 # Set the legend title
                     legend.labs = c("Male", "Female"), # 指定图例分组标签 # Specify the legend grouping label
                     palette = c(blue, orange),         #自定义颜色 # Custom colors

                     xlab = "Months",fontsize=2.5,      # 调节风险表字体大小 # Adjust the font size of the risk table
                     xlim = c(0,72), break.x.by = 12,
                     # 设置risk table xy轴及标签格式 # Set the risk table xy axis and label format
                     tables.theme = theme_survminer(base_size = 8,
                                                    #base_family = "Arial",
                                                    font.main = c(8, "plain", "black"),
                                                    font.x = c(8, "plain", "black"),
                                                    font.y = c(8, "plain", "black"),
                                                    font.tickslab = c(8, "plain", "black")))

p2 <- ggsurv$table + 
  theme(legend.position = "none") + labs(title = "") # 删除风险表的title # Delete the title of the risk table
p2

# 组图
# merge plots
plot_grid(p1,p2,ncol=1,
          rel_heights = c(1,0.4),align = 'v')

# 保存为pdf文件，是矢量图，可以用Illustrator等工具继续编辑
# Saved as a pdf file, it is a vector illustration that can be continued with tools such as Illustrator
pdf("smoothHaz.pdf", width = 3, height = 4)
plot_grid(p1,p2,ncol=1,
          rel_heights = c(1,0.4),align = 'v')
dev.off()

# 或者保存为tiff
# Or save as a tiff
#ggsave(filename = "smoothHaz.tiff",width = 8,height = 8,units = 'cm',dpi = 300,compression='lzw')

# 或者导入ppt继续编辑
# Or import PPT to continue editing
#export::graph2ppt(file = "smoothHaz.pptx",width = 3,height = 4)