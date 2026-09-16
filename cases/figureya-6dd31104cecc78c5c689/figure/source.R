# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(tidyverse)
library(ggplot2)

# 显示英文报错信息
# Show English error messages
Sys.setenv(LANGUAGE = "en")

# 禁止chr转成factor
# Prevent character-to-factor conversion
options(stringsAsFactors = FALSE) 

# 读取细胞计数数据
# Read cell count data
A_Cell_count_by_patient <- read_table("data/003-A_Cell_count_by_patient.txt.gz") %>%
  column_to_rownames("Row")

# 读取细胞富集分数数据 
# Read cell enrichment score data
B_Cell_enrichment_by_patient <- read_table("data/004-B_Cell_enrichment_by_patient.txt.gz") %>%
  column_to_rownames("Row")

# 根据 A_Cell_count_by_patient 文件筛选出符合标准（细胞数目>1000）的病人
# Filter patients with >1000 cells based on A_Cell_count_by_patient
filter_patient_small_1000cell <- colSums(A_Cell_count_by_patient) >= 1000

# 根据筛选好的病人，提取表1和表2中对应的病人信息
# Based on the screened patients, extract the corresponding patient information in Table 1 and Table 2
filtered_dt_A <- A_Cell_count_by_patient[, filter_patient_small_1000cell]
filtered_dt_B <- B_Cell_enrichment_by_patient[, filter_patient_small_1000cell]

# 保存到文件，便于套用格式
write.csv(filtered_dt_A, "data/001-easy_input_A.csv.gz", quote = F)
write.csv(filtered_dt_B, "data/002-easy_input_B.csv.gz", quote = F)

# 加载数据，Cell counts by patient，用于画气泡图
# Load data for bubble plot (cell counts by patient)
filtered_dt_A <- read.csv("data/001-easy_input_A.csv.gz", row.names = 1)

# 数据处理流程 
# Data processing pipeline
plot_data_A <- as.data.frame(apply(filtered_dt_A, 2, function(x) x/sum(x))) %>% 
  # 猜你可能不需要计算每种细胞所占的比例，就改用下面这行
  #filtered_dt_A %>%#
  #If it is not necessary to calculate the proportion of each type of cell, use the following line instead
  #filtered_dt_A %>%#
  rownames_to_column(var = "Cell") %>%
  rowwise() %>%
  
  # 计算各分组均值
  # Calculate group means
  transmute(
    Cell = factor(Cell, levels = rev(rownames(filtered_dt_A))),
    Normal = mean(c_across(starts_with("Normal"))),
    MMRp = mean(c_across(starts_with("MMRp"))),
    MMRd = mean(c_across(starts_with("MMRd")))
  ) %>%
  ungroup() %>%
  
  # 转换成长格式 
  # Convert to long format
  pivot_longer(
    cols = -Cell,
    names_to = "Patient_group",
    values_to = "mean_cell_number"
  ) %>%
  
  # 设置分组顺序
  # Set group order
  group_by(Patient_group) %>%
  mutate(
    Patient_group = factor(Patient_group, levels = c("Normal", "MMRp", "MMRd"))
  ) 

# 加载数据，Cell enrichment by patient，用于画热图
# Load data for heatmap (cell enrichment by patient)
filtered_dt_B <- read.csv("data/002-easy_input_B.csv.gz", row.names = 1)

# 数据处理流程 
# Data processing pipeline
plot_data_B <- filtered_dt_B %>%
  rownames_to_column(var = "Cell") %>%
  rowwise() %>%
  
  # 计算各分组均值
  # Calculate group means
  transmute(
    Cell = factor(Cell, levels = rev(rownames(filtered_dt_A))),
    Normal = mean(c_across(starts_with("Normal"))),
    MMRp = mean(c_across(starts_with("MMRp"))),
    MMRd = mean(c_across(starts_with("MMRd")))
  ) %>%
  ungroup() %>%
  
  # 转换成长格式 
  # Convert to long format
  pivot_longer(
    cols = -Cell,
    names_to = "Patient_group",
    values_to = "mean_cell_number"
  ) %>%
  
  # 设置分组顺序
  # Set group order
  group_by(Patient_group) %>%
  mutate(
    Patient_group = factor(Patient_group, levels = c("Normal", "MMRp", "MMRd"))
  ) 

# 首先构建一个计算 `Pvalue` 的函数
# Kruskal-Wallis test function
ks <- function(Cell = Cell){
  MMRd <- as.numeric(MMRd_cell_data[Cell, ])
  MMRp <- as.numeric(MMRp_cell_data[Cell, ])
  data <- c(MMRd, MMRp) 
  group = rep(
    c("MMRd", "MMRp"), times = c(length(MMRd), length(MMRp))
  )
  kruskal.test(data, group)$p.value
}

# 准备MMRd组细胞数据 
# Prepare MMRd group cell data
MMRd_cell_data <- filtered_dt_A %>%
  select(starts_with("MMRd"))

# 准备MMRp组细胞数据
# Prepare MMRp group cell data
MMRp_cell_data <- filtered_dt_A %>%
  select(starts_with("MMRp"))

# 计算并处理P值 
# Calculate and process p-values
Pvalue <- data.frame(
  Cell = row.names(filtered_dt_B),
  Pvalue = sapply(row.names(filtered_dt_B), ks, simplify = T)
  ) %>%
  mutate(
    FDR = p.adjust(Pvalue, method = "fdr"),
    label = ifelse(FDR < 0.05, paste0("*", str_extract(Cell, "[0-9]+")), str_extract(Cell, "[0-9]+"))
      )

# 保存结果到CSV文件 
# Save results to CSV file
write.csv(Pvalue, "data/006-output_Pvalue.csv.gz", row.names = F)

# 创建基础图形对象 
# Create base plot object
p <- ggplot() +
  
  # 绘制热图部分 
  # Heatmap layer
  geom_tile(
    data = plot_data_B,
    aes(Patient_group, Cell, fill = mean_cell_number), 
    colour = "white", size = 1
  ) +
  
  # 设置热图颜色梯度 
  # Set heatmap color gradient
  scale_fill_gradientn(
    colours  = gplots::bluered(128),
    limit = c(-50, 50),
    breaks = c(-50, 0, 50),
    # breaks = seq(-50, 50, by = 10),
    labels = c("-50", "0", "50"),
    name = "Enrichment \nscore vs Normal"
    ) +
  
  # 绘制气泡图部分 
  # Bubble plot layer
  geom_point(
    data = plot_data_A,
    aes(Patient_group, Cell, size = mean_cell_number),
    shape = 1
  ) +
  
  # 设置气泡大小标度 
  # Set bubble size scale
  scale_size_area(
    breaks = c(0.01, 0.05, 0.1, 0.15, 0.2, 0.25, 0.3),
    labels = c(0.01, 0.05, 0.1, 0.15, 0.2, 0.25, "> 0.3"),
    name = "% among\nall immune cells"
  ) + 
  
  # 设置坐标轴和标签 
  # Axis and label settings
  labs(
    x = "",
    y = ""
  ) +
  scale_x_discrete(position = "top") +
  
  # 主题设置 
  # Theme settings
  theme_bw() +
  theme(
    panel.grid.major = element_blank(),
    axis.text.x = element_text(angle = 90),
    legend.position = "bottom", 
    legend.direction="vertical",
    legend.title = element_text(angle = 90),
    legend.title.align = 0.5,
    legend.box.just = "left"
    ) +
  
  # 图例细节调整 
  # Legend fine-tuning
  guides(
     fill = guide_colorbar(title.position = "left", order = 1),
     size = guide_legend(title.position = "left", order = 2)
     )

p

# 在基础图形p上添加y轴标签设置 
# Add y-axis label settings to base plot p
p1 <- p +  scale_y_discrete(labels = rev(Pvalue$label), position = "left") 
p1

# 保存PDF格式图形
# Save plot as PDF
ggsave("heatmap_bubble_plot_width3.pdf", p1, height = 10, width = 3, device = "pdf")

# 调整输出比例，就变成了方格
# By adjusting the output ratio, it becomes a grid
ggsave("heatmap_bubble_plot_width1.5.pdf", p1, height = 10, width = 1.5, device = "pdf")