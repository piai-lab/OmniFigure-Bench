# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

#Read drug clinical dataset
drugs <- read.csv("data/001-drugs.csv.gz", stringsAsFactors = FALSE)
# Create a node data frame
nodes <- data.frame(
  name=c(as.character(drugs$source), 
         as.character(drugs$target)) %>% unique())
# Reformat
drugs$IDsource <- match(drugs$source, nodes$name)-1 
drugs$IDtarget <- match(drugs$target, nodes$name)-1


#Read drug clinical dataset
drug <- read.csv("data/002-drug.csv.gz", stringsAsFactors = FALSE)
levels(drug$`glucose（mmol/L）`) <- rev(levels(drug$`glucose（mmol/L）`))

#| label: fig-BasicSankeyDiagram3
#| fig-cap: "Basic Sankey Diagram"
#| out.width: "95%"
#| warning: false

# Basic Sankey Diagram
p4_1 <- ggplot(drug,
       aes(x = time, stratum = level, alluvium = id,
           y = value,
           fill = level, label = level)) +
  scale_x_discrete(expand = c(.1, .1)) +
  geom_flow() +
  geom_stratum(alpha = .5) +
  geom_text(stat = "stratum", size = 3) +
  theme(legend.position = "none") 

p4_1