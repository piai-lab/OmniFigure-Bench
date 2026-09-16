# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Loading data
data <- read.csv('data/001-lollipop_1.csv.gz', row.names = 1) # Correlation analysis data reading
# View the dataset
head(data)

#| label: fig-1.1BasicPlot
#| fig-cap: "Basic Lollipop Plot"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 4

# Basic Lollipop Plot
# Convert correlation coefficients and p-values to categorical variables
data$pvalue_group <- cut(data$pvalue,
                         breaks = c(0, 0.2, 0.4, 0.6,0.8, 1),
                         labels = c("< 0.2","< 0.4","< 0.6","< 0.8","<1"),
                         right=FALSE)# right=FALSE表示表示区间为左闭右开
data$cor_group_size <- cut(abs(data$cor),# 绝对值
                      breaks = c(0, 0.1, 0.2, 0.3, 0.4, 0.5),
                      labels = c("0.1","0.2","0.3","0.4","0.5"),
                      right=FALSE) 
# Order
data = data[order(data$cor),]
data$cell = factor(data$cell, levels = data$cell)

p = ggplot(data, 
           aes(x = cor, y = cell, color = pvalue_group)) +
  scale_color_manual(name="pvalue",
                     values = c("#146432", 
                                "#4DB748", 
                                #"#FAA519", # Since there is no data in this interval, comment it out.
                                "#FABECD" #,
                                #"#FAD700" #Since there is no data in this interval, comment it out.
                                ))+ # Color selection of candies in lollipops
  geom_segment(aes(x = 0, y = cell, xend = cor, yend = cell),
               color = 'black', # Drawing of the stick in a lollipop
               linewidth = 0.5) +
  geom_point(aes(size = cor_group_size))+ # Drawing of candy in lollipop
  labs(title = "COL17A1", # Image title
       size = "abs(cor)") + # legend name
  guides(color = "none")+ # Hide redundant legends
  theme_bw()+ 
  theme(plot.title=element_text(size=8,  # title size
                                hjust=0.5 ), # title position
        legend.position = "bottom", # legend position
        text = element_text(family = "serif"), # Set the font to Times New Roman
        panel.grid = element_line(linetype = "dotted",color='grey')) 
p

#| label: fig-1.2BasicPlot
#| fig-cap: "Add text message"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 4

data$pvalue_col <- cut(data$pvalue,
                       breaks = c(0, 0.05,1),
                       labels = c("< 0.05","> 0.05"),
                       right=FALSE) # Add color classification information to data
data$pvalue_text <- ifelse(data$pvalue>0.05,sprintf("%.3f", data$pvalue),'<0.001') # Add the text you want to draw in data
p1 = ggplot()+
  geom_text(data,mapping = aes(x = 0, y = cell, color = pvalue_col, 
                               label = pvalue_text))+
  scale_color_manual(name="",values = c("red", "black"))+
  theme_void()+
  theme(text = element_text(family = "serif"))+
  guides(color=F) # remove legend

p|p1

#| label: fig-2.1AddLegend
#| fig-cap: "Add legend"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 4

stack_data = data.frame( x = c("legend","legend","legend","legend","legend"),
                         class = c("0-0.2", "0.2-0.4", "0.4-0.6", "0.6-0.8",  "0.8-1"),
                         color_range = c(0.2,0.2,0.2,0.2,0.2))

p2 <- ggplot(stack_data, aes(x = x, y = color_range, fill = class)) +
  geom_bar(stat = 'identity', position = "stack", width = 0.3) +
  scale_fill_manual(name = "P-value",values = c("#146432", "#4DB748", "#FAA519", "#FABECD", "#FAD700")) +  # Set Color
  scale_y_continuous(breaks = seq(0, 1, by = 0.2), 
                     labels = c("0","0.2","0.4","0.5","0.8","1.0" ), 
                     sec.axis = sec_axis(~., breaks = seq(0, 1, by = 0.2), 
                                         labels = c("0", "0.2", "0.4", "0.6", "0.8", "1.0"))) +  # Set the y-axis scale and move the y-axis to the right
  labs(title = "pvalue")+ # Image title
  theme_minimal() +
  theme(axis.text.x = element_blank(),  
        axis.title.x = element_blank(),  
        axis.text.y = element_blank(), 
        axis.title.y = element_blank(),  
        panel.grid = element_blank(),    
        plot.margin = unit(c(0, 0, 0, 0), "cm"),  
        axis.text.y.right = element_text(size = 12),  
        legend.position = "none", 
        plot.title=element_text(size=10, 
                                hjust=0.5 ), 
        text = element_text(family = "serif"))

p|p1|p2