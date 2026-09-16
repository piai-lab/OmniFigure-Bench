# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(echo = TRUE)

source("install_dependencies.R")

library(org.Hs.eg.db)         # 加载人类基因注释数据库｜Load human gene annotation database
library(clusterProfiler)      # 加载富集分析工具包｜Load enrichment analysis toolkit
library(ggplot2)              # 加载绘图包｜Load plotting package
library(reshape2)             # 加载数据重塑包｜Load data reshaping package
library(igraph)               # 加载网络分析包｜Load network analysis package
library(magrittr)             # 加载管道操作包｜Load pipe operator package

Sys.setenv(LANGUAGE = "en") #显示英文报错信息 #Display English error message
options(stringsAsFactors = FALSE) #禁止chr转成factor #Disable chr conversion to factor

mycircle <- function(coords, v=NULL, params) {
  vertex.color <- params("vertex", "color")
  if (length(vertex.color) != 1 && !is.null(v)) {
    vertex.color <- vertex.color[v]
  }
  vertex.size  <- 1/200 * params("vertex", "size")
  if (length(vertex.size) != 1 && !is.null(v)) {
    vertex.size <- vertex.size[v]
  }
  vertex.frame.color <- params("vertex", "frame.color")
  if (length(vertex.frame.color) != 1 && !is.null(v)) {
    vertex.frame.color <- vertex.frame.color[v]
  }
  vertex.frame.width <- params("vertex", "frame.width")
  if (length(vertex.frame.width) != 1 && !is.null(v)) {
    vertex.frame.width <- vertex.frame.width[v]
  }
  
  mapply(coords[,1], coords[,2], vertex.color, vertex.frame.color,
         vertex.size, vertex.frame.width,
         FUN=function(x, y, bg, fg, size, lwd) {
           symbols(x=x, y=y, bg=bg, fg=fg, lwd=lwd,
                   circles=size, lheight = 30, add=TRUE, inches=FALSE)
         })
}

add.vertex.shape("fcircle", clip=igraph.shape.noclip,
		 plot=mycircle, parameters=list(vertex.frame.color=1,
                                  vertex.frame.width=1))

# Give your focus official gene_symbol
sourceGene <- "CD274"

# Given name will be shown on the plot instead.
sourceName <- "PD-L1" 

idata <- read.table(file = "data/001-comppi--interactors_of_Q0GN75.txt.gz", sep = "\t", header = T, quote = "")
idata[1:4,]

# 提取各种证据及其对应的score，每个证据单独一行
# Extract various evidences and their corresponding scores, each evidence in a separate line
ilinks <- NULL
for(i in 1:nrow(idata)){
  for(j in strsplit(idata$Major.Loc.With.Loc.Score[i], split = "\\|")[[1]]){
    tmp <- strsplit(j, split = "\\(")[[1]]
    ilinks <- rbind(ilinks, c(idata$Interactor[i], 
                              tmp[1],
                              gsub(pattern = "\\)", "", tmp[2])))
  }
}
colnames(ilinks) <- c("Interactor", "Loc","LocScore")
ilinks <- as.data.frame(ilinks)
head(ilinks)

# filter out outlier link
# 这里提取以下6种，实际应用时根据你自己的数据修改
# Extract the following 6 types here, modify according to your own data in actual application
ilinks <- ilinks[ilinks$Loc %in% c("Cytosol", "Secretory-pathway", "Extracellular", "Membrane","Mitochondrion", "Nucleus"),]

# convert uniprot id to gene symbol
idMap <- bitr(idata$Interactor, "UNIPROT", toType = "SYMBOL", OrgDb = org.Hs.eg.db)
ilinks$gene <- idMap$SYMBOL[match(ilinks$Interactor, idMap$UNIPROT)]

# 根据网页提供的公式计算相互作用打分：
# Calculate the interaction score according to the formula provided on the web page:
# http://comppi.linkgroup.hu/help/scores
ilinks$LocScore <- as.numeric(ilinks$LocScore)
locScoreMat <- dcast(ilinks, formula = gene ~Loc, value.var = "LocScore", fun.aggregate = mean)
locScoreMat[is.na(locScoreMat)] <- 0
rownames(locScoreMat) <- locScoreMat$gene
locScoreMat <- locScoreMat[,-1]
locScoreMat$InteractionScore <- 1- apply(locScoreMat[,1:6], 1, function(x) prod(1-x*locScoreMat[sourceGene,]))

# prepare network elements
ilinks$source <- sourceGene
ilinks$target <- ilinks$gene
links <- unique(ilinks[,c("source", "target", "Loc")]) # remove duplicated genes
links <- links[links$target  != sourceGene,] # remove sourceGene 
links$score <- locScoreMat[links$target, "InteractionScore"]

# 删除包含 NA 的行
# Remove rows containing NA
links <- links[!is.na(links$score), ]

# 保存到文件
# Save to file
write.csv(links, "data/002-easy_input.csv.gz", quote = F, row.names = F)

# 读取相互作用关系和score
# Read the interaction relationship and score
links <- read.csv("data/002-easy_input.csv.gz", header = T)
head(links)

net <- graph_from_data_frame(links, directed = F)

pal_loc <- setNames(RColorBrewer::brewer.pal(7, name = "Set3")[-2], 
                      sort(unique(links$Loc)))

# see plot.igraph for more settings 
vertexes <- get.vertex.attribute(net, "name")
net %<>% 
  set.vertex.attribute("label", 
                       value = ifelse(vertexes == sourceGene, 
                                      sourceName, vertexes)) %<>%
  set.edge.attribute("color", 
                     value = pal_loc[links$Loc]) %<>%
  set.edge.attribute("weight", 
                     value = links$score)

set.seed(777)
lay <- layout_with_dh(net) #weight.node.dist = unique(links[,c("target","score")])$score) # weight here may be invalid!

# plot in SVG device, then you may use Adobe Illustrator 
# to fine tune the network map. 
# Such as adjust the text position to avoid overlapping.

pdf(file = "interaction.pdf", width = 6, height = 8)
plot(net, layout = lay, 
     vertex.shape = 'fcircle',
     vertex.size = ifelse(vertexes == sourceGene, 15, 3),
     vertex.color = "hotpink",
     vertex.frame.color = ggplot2::alpha("white", alpha = 0.5),
     vertex.frame.width = ifelse(vertexes == sourceGene, 30, 0.1),
     vertex.label.color = ifelse(vertexes == sourceGene, "black", "grey30"),
     vertex.label.family = "sans",
     vertex.label.cex = ifelse(vertexes == sourceGene, 0.9, 0.6),
     edge.curved = curve_multiple(net, start = 0.06)) 
     # fine tune "start" to get better visual effect. To shrink multiple edges using smaller value.
legend(-1, -1, legend= names(pal_loc),
       col= pal_loc, lty=1, cex=0.6,
       box.lty=1, box.lwd=1, box.col="black")
dev.off()