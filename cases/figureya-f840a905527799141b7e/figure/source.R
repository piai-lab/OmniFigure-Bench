# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")
library(survival) # 生存分析 survival analysis
library(survminer) # 生存曲线绘制 survival curve plotting
Sys.setenv(LANGUAGE = "en") #显示英文报错信息 # Display English error messages
options(stringsAsFactors = FALSE) #禁止chr转成factor # Disable conversion of chr to factor

dd <- data.table::fread("data/001-easy_input.csv.gz",data.table = F)
dd[1:3,]

## 自定义颜色
## Custom colors
orange <- "#EB736B"
blue <- "#57B5AB"

## 提取数据
## Extract data
rt <- dd[dd$age==">=60",] 

## 生存分析
## Survival analysis
fit <- survfit(Surv(futime, fustat) ~ Risk, data = rt)

## 作图
## Plot
ggsurvplot(fit,
           pval = TRUE,
           palette = c(orange, blue),
           title="age>=60",
           xlab="Time in days")

mysurvplot <- function(cols=cols,filter=filter){
  ## 过滤条件 ## Filter condition
  index = dd[,cols]==filter
  ## 按行过滤数据 ## Filter data by row
  rt = dd[index,]
  ## 生存分析 ## Survival analysis
  fit = survfit(Surv(futime, fustat) ~ Risk, data = rt)
  ## 计算p值 ## Calculate p-value
  x = survdiff(Surv(futime, fustat) ~ Risk, data = rt)
  pValue=1-pchisq(x$chisq,df=1)
  pValue= round(pValue,3)
  ## 作图 ## Plot
  p=ggsurvplot(fit,
             pval = pValue,
             palette = c(orange, blue),
             title=paste0(cols,filter),
             xlab="Time in days")
  return(p)
}

# 举三个例子测试函数
# Test the function with three examples
mysurvplot("age","<60")
mysurvplot("gleason",">7")
mysurvplot("stage","T1+T2")

# 为了方便批量操作，把筛选条件写成向量形式
# For ease of batch operation, write the filter criteria as a vector
cols <- c("age","age","gleason","gleason","psa","psa","stage","stage")
filter <- c(">=60","<60","<=7",">7","<=10",">10","T1+T2","T3+T4")

p <- list()
for ( i in 1:length(cols)) {
  p[[i]] = mysurvplot(cols[i],filter[i])
}

## arrange_ggsurvplots来自于survminer包，用于排列结果
## print = T，直接显示
## arrange_ggsurvplots comes from the survminer package and is used to arrange the results.
## print = T, direct display
arrange_ggsurvplots(p, print = T,
                    ncol = 4, nrow = 2,
                    labels=LETTERS[1:8])

## 或者print = F, 然后保存到PDF文件
## Or print = F, then save to PDF file
res <- arrange_ggsurvplots(p, print = F,
                           ncol = 4, nrow = 2)
ggsave("subgroupSurv.pdf", res, width = 20, height = 10)