# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| label: fig-2.23PartPieChart
#| fig-cap: "Part highlights the pie chart"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 6
#| fig-height: 6
#| eval: false

# Create a data frame
data <- data.frame(
  gene = c("HRAS", "NRAS", "RET fusion", "MAP2K1", "ROS1 fusion", "ERBB2", 
           "ALK fusion", "MET ex14",  "BRAF", "EGFR", "KRAS", "None", "RIT1",
           "ERBB2 amp", "MET amp", "NF1"),
  percentage = c(0.4, 0.4, 0.9, 0.9, 1.7, 1.7, 1.3, 4.3,  7.0, 11.3, 32.2, 24.4,
                 2.2, 0.9, 2.2, 8.3)
)
data$gene <- factor(data$gene,levels = data$gene)
data$focus = c(rep(0, 12), rep(0.2, 4))
data$anno <- ifelse(data$gene == "KRAS", "KRAS\n(32.2%)",
                    ifelse(data$gene == "EGFR", "EGFR\n(11.3%)",
                           ifelse(data$gene == "BRAF", "BRAF\n(7.0%)",
                                  ifelse(data$gene == "None", "None\n(24.4%)",
                                         ifelse(data$gene == "NF1", "NF1\n(8.3%)", NA)))))
data <- 
  data %>%
  mutate(end_angle = 2*pi*cumsum(percentage)/100,
         start_angle = lag(end_angle, default = 0),
         mid_angle = 0.5*(start_angle + end_angle)) %>%
  mutate(legend = paste0(gene," (",percentage,"%)"))

data$legend <- factor(data$legend,levels = data$legend)

col <- c("#891619","#040503","#AF353D","#CF5057","#EE2129","#E7604D","#F58667","#F7A387","#FBC4AE","#FDE2D6","#FDF1EA","#AAD9C0","#0073AE","#069BDA","#68B0E1","#B8CBE8")

# Draw a pie chart using ggplot
pie <- 

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)

  ggplot() +
  geom_arc_bar(data=data, stat = "pie", # Draw pie charts in normal Cartesian coordinates, not polar coordinates
               aes(x0=0,y0=0,r0=0,r=2, # If you need a donut chart, just change r0 to 1.
                   amount=percentage,
                   fill=gene,color=gene,
                   explode=focus)) +
  geom_arc(data=data[1:8,], size=1,color="black",
           aes(x0=0, y0=0, r=2.1, start = start_angle, end = end_angle)) +
  geom_arc(data=data[11,], size=1,color="grey60",
           aes(x0=0, y0=0, r=2, start = start_angle-0.3, end = end_angle+0.3)) +
  geom_arc(data=data[13:15,], size = 1,color="black",
           aes(x0=0,y0=0,r=2.3,size = index,start = start_angle, end = end_angle))+
  annotate("text", x=1.3, y=0.9, label=expression(atop(italic("BRAF"),"(7.0%)")), 
           size=6, angle=0, hjust=0.5) +
  annotate("text", x=1.4, y=0.08, label=expression(atop(italic("EGFR"),"(11.3%)")),
           size=6, angle=0, hjust=0.5) +
  annotate("text", x=0.2, y=-1.1, label=expression(atop(italic("KRAS"),"(32.2%)")),
           size=6, angle=0, hjust=0.5) +
  annotate("text", x=-1.2, y=0.1, label="None\n(24.4%)", size=6, angle=0, 
           hjust=0.5) +
  annotate("text", x=-0.5, y=1.75, label=expression(atop(italic("NF1"),"(8.3%)")),
           size=6, angle=0, hjust=0.5) +
  coord_fixed() +
  theme_no_axes() +
  scale_fill_discrete(breaks=data$gene[c(1:8, 13:15)],
                      labels=data$legend[c(1:8, 13:15)], type=col) +
  scale_color_discrete(breaks=data$gene[c(1:8, 13:15)],
                       labels=data$legend[c(1:8, 13:15)], type=col) +
  theme(panel.border = element_blank(),
        legend.margin = margin(t = 1,r = 0,b = 0,l = 0,unit = "cm"),
        legend.title = element_blank(),
        legend.text = element_text(size=14),
        legend.key.spacing.y = unit(0.3,"cm"),
        legend.key.width = unit(0.4,"cm"),
        legend.key.height = unit(0.4,"cm"))

pie