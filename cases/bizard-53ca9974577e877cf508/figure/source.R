# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")
otutab <- read.csv(gzfile("data/001-otutab.gz"), check.names=FALSE)
t(otutab) -> totu
c_net_calculate(totu, method = "spearman") -> corr
c_net_build(corr, r_threshold = 0.6, p_threshold = 0.05, delete_single = T) -> co_net
class(co_net) 

# Get overall network properties
get_n(co_net)
# View node properties
get_v(co_net) %>% head(5)
# View edge properties
get_e(co_net) %>% head(5)

# Adding classification information to a node
c_net_annotate(co_net, taxonomy["Phylum"], mode = "v") -> co_net1
anno <- data.frame("from" = "s__un_f__Thermomonosporaceae", 
                   "to" = "s__Actinocorallia_herbida", new_atr = "new")
c_net_annotate(co_net, anno, mode = "e") -> co_net1

Abundance_df <- data.frame("Abundance" = colSums(totu))
co_net1 <- c_net_set(co_net, taxonomy["Phylum"], Abundance_df)
co_net1 <- co_net
V(co_net1)$new_attri <- seq_len(length(co_net1))
E(co_net1)$new_attri <- "new attribute"
get_e(co_net1) %>% head(5)

#| label: fig1.1BasicNetwork
#| fig-cap: "Basic Network"
#| out.width: "95%"
#| warning: false
#| message: false

# Basic Network
multi_test <- read.csv(gzfile("data/002-multi_test.gz"), check.names=FALSE)
data("c_net", package = "MetaNet")
multi1 <- multi_net_build(list(Microbiome = micro, Metabolome = metab, Transcriptome = transc))
plot(multi1)

#| label: fig1.2Annotation
#| fig-cap: "Add annotation"
#| out.width: "95%"
#| warning: false
#| message: false

# Set the node class
multi1_with_anno <- c_net_set(multi1, 
                              micro_g, metab_g, 
                              transc_g, 
                              vertex_class = c("Phylum", "kingdom", "type"))

# Set the node size
multi1_with_anno <- c_net_set(multi1_with_anno,
                              data.frame("Abundance1" = colSums(micro)),
                              data.frame("Abundance2" = colSums(metab)),
                              data.frame("Abundance3" = colSums(transc)),
                              vertex_size = paste0("Abundance", 1:3))

plot(multi1_with_anno)

#| label: fig1.3SubNetwork
#| fig-cap: "Filter subnetwork"
#| out.width: "95%"
#| warning: false
#| message: false

# Filter subnetwork
data("multi_net", package = "MetaNet")
multi2 <- c_net_filter(multi1_with_anno, v_group %in% 
                         c("Microbiome", "Metabolome")) %>%
  c_net_filter(., e_class == "intra", mode = "e")

plot(multi2, lty_legend = T, main = "Sub-network") 

#| label: fig1.4MergeNetwork1
#| fig-cap: "Network1"
#| out.width: "95%"
#| warning: false
#| message: false

# Network1
data("c_net")
plot(co_net)

#| label: fig1.4MergeNetwork2
#| fig-cap: "Network2"
#| out.width: "95%"
#| warning: false
#| message: false

# Network2
data("c_net")
plot(co_net2)

#| label: fig1.4MergeNetwork3
#| fig-cap: "Merge Network"
#| out.width: "95%"
#| warning: false
#| message: false

# Merge Network
co_net_union <- c_net_union(co_net, co_net2)
plot(co_net_union)