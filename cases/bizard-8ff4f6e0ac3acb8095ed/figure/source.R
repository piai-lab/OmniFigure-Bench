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

#| label: fig1BasicPlot
#| fig-cap: "Basic Circular Packing Chart"
#| out.width: "95%"
#| warning: false
#| fig-width: 8
#| fig-height: 8

## color
data_BP1 <- data_BP
data_BP1$pvalue_log <- -log10(data_BP1$pvalue)
packing_BP <- circleProgressiveLayout(data_BP1$pvalue_log, sizetype='area' )


# Merging plotting data
data_BUBBLE_BP <- cbind(data_BP1, packing_BP)

# Generate the coordinates of each vertex of the circle, where npoint is the number of vertices.
dat.gg_BP <- circleLayoutVertices(packing_BP, npoints=50)

# plot
p <- ggplot() + 
  geom_polygon(data = dat.gg_BP, 
               aes(x, y, group = id, fill=as.factor(id)), 
               colour = "black", alpha = 0.6) +
  scale_fill_manual(values = magma(nrow(data_BUBBLE_BP))) + # change color
  geom_text(data = data_BUBBLE_BP,
            aes(x, y, size=pvalue_log, label = str_wrap(BP,width = 10)),
            show.legend = FALSE) +
  scale_size_continuous(range = c(0.5,1.5)) +
  theme_void() + 
  theme(legend.position="none",
        plot.title = element_text(hjust=0.5,size = 20)) +
  coord_equal() +
  ggtitle("Basic circular packing chart + custom colors")

p

#| label: fig2Color
#| fig-cap: "Color mapping data size"
#| out.width: "95%"
#| warning: false
#| fig-width: 8
#| fig-height: 8

# Basic Circular Packing Chart (ggplot2) ----
# plot ----
# Returns the position and size of each bubble.
data_BP1 <- data_BP
data_BP1$pvalue_log <- -log10(data_BP1$pvalue)
packing_BP <- circleProgressiveLayout(data_BP1$pvalue_log, sizetype='area' )


# Merging plotting data
data_BUBBLE_BP <- cbind(data_BP1, packing_BP)

# Generate the coordinates of each vertex of the circle, where npoint is the number of vertices.
dat.gg_BP <- circleLayoutVertices(packing_BP, npoints=50)

# value maps to NES value
dat.gg_BP$NES <- rep(data_BP1$NES, each=51) 

# plot
ggplot() + 
  geom_polygon(data = dat.gg_BP, aes(x, y, group = id, fill=NES), # Color indicates NES value.
               colour = "black", alpha = 0.6) +
  scale_fill_continuous(type = "viridis")+

# Add labels + control size
  geom_text(data = data_BUBBLE_BP,
            aes(x, y, size=pvalue_log, label = str_wrap(BP,width = 10)),
            show.legend = FALSE) +
  scale_size_continuous(range = c(0.5,1.5)) +

# theme
  theme_void()  + 
  theme(plot.title = element_text(hjust=0.5,size = 20)) + 
  coord_equal()+
  ggtitle("Biological Process")