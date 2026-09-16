# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(glmnet) # 做LASSO和LR # Perform LASSO and LR
library(randomForest) # 做RF # Perform RF
library(pROC) # 绘制ROC # Plot ROC
Sys.setenv(LANGUAGE = "en") #显示英文报错信息 # Display English error messages
options(stringsAsFactors = FALSE) #禁止chr转成factor # Disable conversion of chr values to factors

# 加载输入数据
# Load input data
dat <- read.csv("data/001-easy_input.csv.gz",row.names = 1,header = T,check.names = F,stringsAsFactors = F) 
sam <- rownames(dat) # 取出样本名 # Extract sample names

# 1. 例文第一步：构建5-fold交叉验证的样本集
# 1. Example Step 1: Construct a sample set for 5-fold cross-validation

# 自定义函数分割样本（无重复）
# Custom function to split samples (no duplication)
createFolds <- function(strat_id, k, seed = 123456) {
  set.seed(seed)
  if(k > length(strat_id)) {
    k <- length(strat_id)
  }	
  perm <- sample(length(strat_id))
  strat_id <- factor(strat_id, levels=sample(unique(strat_id)))
  
  strat_order <- order(strat_id[perm])
  
  num_item_per_fold_ceil <- ceiling(length(strat_id) / k)
  
  fold_ids <- rep(seq_len(k), times= num_item_per_fold_ceil)
  fold_ids <- fold_ids[seq_along(strat_id)]
  
  folds <- split(perm[strat_order], fold_ids)
  names(folds) <- paste0("Fold", seq_len(k))	
  return(folds)
}

# 样本随机分为5-fold且不重复
# Randomly divide samples into 5 folds without duplication
n.fold <- 5 # 交叉验证次数 # Number of cross-validation runs
seed = 12345678 # 设置种子使得结果可重复 # Set the seed to make the results reproducible
fold <- createFolds(sam,n.fold,seed = seed)

test_pred_LR <- test_pred_RF <- NULL # 初始化结果数据框 # Initialize the result data frame
for (i in 1:n.fold) {
  train_sam <- sam[-fold[[i]]] # 去除该折，即余下4折为训练集 # Remove this fold, so the remaining 4 folds are the training set
  test_sam <- setdiff(sam,train_sam) # 余下样本为测试集 # The remaining samples are the test set
  
  # 训练集数据
  # Training set data
  train_dat <- dat[train_sam,]
  train_dat$group <- ifelse(train_dat$group == "NR",0,1)
  
  # 验证集数据
  # Validation set data
  test_dat <- dat[test_sam,]
  test_dat$group <- ifelse(test_dat$group == "NR",0,1)
  
  # 2. 例文第二步：LASSO回归在训练集里筛选变量
  # 2. Example, step 2: LASSO regression filters variables in the training set
  set.seed(seed)
  x <- as.matrix(train_dat[,setdiff(colnames(train_dat),"group")])
  y <- train_dat$group
  cvfit = cv.glmnet(x, y, 
                    nfold=10, #10-fold cross-validation
                    family = "binomial", type.measure = "class")
  myCoefs <- coef(cvfit, s="lambda.min")
  lasso_fea <- rownames(coef(cvfit, s = 'lambda.min'))[coef(cvfit, s = 'lambda.min')[,1]!= 0] # 提出系数非0的变量 # Extract variables with non-zero coefficients
  lasso_fea <- setdiff(lasso_fea,"(Intercept)")

  # 3. 例文第三步：利用LR在4折数据中构建预测模型，验证余下1折
  # 3. Example, Step 3: Use LR to build a prediction model on 4 folds of data and validate on the remaining 1    fold
  # 用lasso features构建LR预测模型
  # Build an LR prediction model using lasso features

  cat("LR",i,"...\n")
  model_LR <- glm(group ~ ., 
                  data = train_dat[,c("group",lasso_fea)], 
                  family = "binomial")
  
  # 基于LR算法预测验证集概率，并合并真实结果
  # Predict the probability of the validation set based on the LR algorithm and merge the actual results
  test_pred_LR <- rbind.data.frame(test_pred_LR,
                                   data.frame(prob = predict(model_LR, newdata = test_dat,type="response"),
                                              group = test_dat$group,
                                              stringsAsFactors = F),
                                   stringsAsFactors = F)
       
  # 4. 例文第四步：利用RF在4折数据中构建预测模型，验证余下1折
  # 4. Example Step 4: Use RF to build a prediction model on 4 folds of data and validate the remaining fold
  # 用lasso features构建RF预测模型
  # Build an RF prediction model using lasso features
  cat("RF",i,"...\n")
  model_RF <- randomForest(group ~ ., 
                           data = train_dat[,c("group",lasso_fea)],
                           ntree = 1000, # 树的数目，例文为1000 # Number of trees, 1000 in the example
                           nPerm = 50, # 扰动次数，一般为50 # Number of perturbations, typically 50
                           mtry = floor(sqrt(ncol(train_dat)-1)), 
                           proximity = T,
                           importance = T)
  
  # 基于RF算法预测验证集概率，并合并真实结果
  # Predict the probability of the validation set based on the RF algorithm and merge the actual results
  test_pred_RF <- rbind.data.frame(test_pred_RF,
                                   data.frame(prob = predict(model_RF, newdata = test_dat,type="response"),
                                              group = test_dat$group,
                                              stringsAsFactors = F),
                                   stringsAsFactors = F)  
  cat("\n")
}

jco <- c("#2874C5","#EABF00")

pdf("LR_RF.pdf")
LR.roc <- plot.roc(test_pred_LR$group,test_pred_LR$prob,ylim=c(0,1),xlim=c(1,0),
                   smooth=F, #绘制平滑曲线 #Draw a smooth curve
                   ci=TRUE, 
                   main="",
                   col=jco[1],#线的颜色 #Line color
                   lwd=2, #线的粗细 #Line thickness
                   legacy.axes=T,
                   print.auc = F)

RF.roc <- plot.roc(test_pred_RF$group,test_pred_RF$prob,ylim=c(0,1),xlim=c(1,0),
                   smooth=F, #绘制平滑曲线 #绘制平滑曲线 #Draw a smooth curve
                   ci=TRUE,  
                   main="",
                   col=jco[2],#线的颜色 #Line color
                   lwd=2, #线的粗细 #Line thickness
                   legacy.axes=T,
                   print.auc = F,
                   add = T)

legend.label <- c("AUC",paste0("LR: ",round(LR.roc$auc,3)),paste0("RF: ",round(RF.roc$auc,3)))
legend("bottomright", 
       legend = legend.label,
       col = c(NA,jco[1:2]),
       lwd = 2,
       bty="n")
invisible(dev.off())