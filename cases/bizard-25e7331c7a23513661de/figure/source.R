# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

#GO BP
data_BP <- readr::read_csv("data/001-data_BP.csv.gz")

#flare
data_edges <- flare$edges
data_vertices <- flare$vertices

#KEGG
data_KEGG <- readr::read_csv("data/002-data_KEGG.csv.gz")

#KEGG_type
data_KEGG_type <- readr::read_csv("data/003-data_KEGG_type.csv.gz")
data_KEGG_type$pvalue_log <- -log10(data_KEGG_type$pvalue)
summary(data_KEGG_type)
data_KEGG_type1 <- data_KEGG_type %>%
  dplyr::select(type, subtype, PW, pvalue_log, NES) %>%
  arrange(type, subtype)

#| label: fig3Background
#| fig-cap: "Custom Background"
#| out.width: "95%"
#| warning: false
#| fig-width: 8
#| fig-height: 8

## Custom Background
# Color mapping data values
data_KEGG1 <- data_KEGG
data_KEGG1$pvalue_log <- -log10(data_KEGG1$pvalue)
packing_KEGG <- circleProgressiveLayout(data_KEGG1$pvalue_log, sizetype='area' )


# Merging plotting data
data_BUBBLE_KEGG <- cbind(data_KEGG1, packing_KEGG)

# Generate the coordinates of each vertex of the circle, where npoint is the number of vertices.
dat.gg_KEGG <- circleLayoutVertices(packing_KEGG, npoints=50)

# value maps to NES value
dat.gg_KEGG$NES <- rep(data_KEGG1$NES, each=51) 


p3 <- ggplot() + 
  geom_polygon(data = dat.gg_KEGG, aes(x, y, group = id, fill=NES),
               colour = "grey", alpha = 0.6, size=.5) +
  scale_fill_distiller(palette = "Spectral", direction = 1 ) +

# Add labels + control size
  geom_label(data = data_BUBBLE_KEGG, 
             aes(x, y, size=pvalue_log, label = str_wrap(PW,width = 15)),
             show.legend = FALSE) +
  scale_size_continuous(range = c(1.5,2)) +

# Theme, Custom
  theme_void()  + 
  theme(
    legend.text = element_text(colour="white", size = 10),
    plot.background = element_rect(fill="black"),
    plot.title = element_text(color="grey", hjust=0.5,size = 20)
  ) + 
  coord_equal() +
  ggtitle("Custom Background")

p3