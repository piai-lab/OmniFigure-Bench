# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
library(randomForest)
library(xgboost)
library(Matrix)
#install.packages("Ckmeans.1d.dp")
#如果此处报错，例如
#Error in install.packages : ERROR: failed to lock directory ‘C:\Users\96251\Documents\R\win-library\4.1’ for modifying
#Try removing ‘C:\Users\96251\Documents\R\win-library\4.1/00LOCK’
#只需要去上述所指定的路径下（例子为C:\Users\96251\Documents\R\win-library\4.1/）删除00LOCK文件夹即可

#install.packages("Ckmeans.1d.dp")
#If encountering errors like:
#Error in install.packages : ERROR: failed to lock directory ‘C:\Users\96251\Documents\R\win-library\4.1’ for modifying
#Try removing the ‘00LOCK’ folder at the specified path (e.g., C:\Users\96251\Documents\R\win-library\4.1/)
library(Boruta)
library(mlbench)

# 显示英文报错信息
# Show English error messages
Sys.setenv(LANGUAGE = "en") 

# 禁止chr转成factor
# Prevent character-to-factor conversion
options(stringsAsFactors = FALSE) 

# 读取数据
# Read data
data <- read.csv("data/001-easy_input.csv.gz", row.names = 1, as.is = F)
set.seed(100)

# 为了节约时间，使用部分数据进行展示
# Use partial data for demonstration
rf_input <- data[, 1:51]

# 寻找最佳mtry参数 
# Find optimal mtry parameter
n <- length(names(rf_input))
outTab <- data.frame()
for (i in 1:(n-1)) {
  mtry_fit <- randomForest(group~., data = rf_input, mtry = i)
  err <- mean(mtry_fit$err.rate)
  print(err)
  outTab <- rbind(outTab,err)
  colnames(outTab) <- "err"
}

# 选取randomforest –mtry节点值，对应误差最小的节点值为41
# Select the randomForest mtry parameter value - the node value with minimum error is 41.
which.min(outTab$err)

# 随机设置决策树的大小，以找到模型内误差基本稳定点所对应的决策树数目
# Randomly set the number of decision trees to identify the point where the model's internal error stabilizes and determine the corresponding optimal number of trees.
ntree_fit <- randomForest(group~., data = rf_input, mtry = 41, ntree = 2000)

# 绘制误差曲线
# Plot error curve
plot(ntree_fit)

# 保存图形
# Save plot
pdf("A_RF.pdf", width = 5, height = 5)
plot(ntree_fit)
dev.off()

# 之后选择ntree值，ntree指定随机森林所包含的决策树数目，默认为500；
# 在1500左右时，模型内误差基本稳定，故取ntree = 1500
# Then select the ntree value. ntree specifies the number of decision trees in the random forest, with a default of 500.
# When reaching around 1500, the model's internal error stabilizes, therefore we set ntree = 1500.
rf <- randomForest(group ~., data = rf_input, mtry = 41, ntree = 1500, importance = T)
rf

# 获取变量重要性
# Get variable importance
importance <- importance(x=rf)
importance

# 保存结果
# Save results
write.table(importance,"data/003-output_importance_RF.txt.gz", col.names = T, row.names = T, sep = "\t", quote = F)

# 绘制重要性图
# Plot importance
pdf("B_RF.pdf", width = 5, height = 5)
varImpPlot(rf)
dev.off()