# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# 1.TCGA database (clinical data on lung cancer in 2020)
TCGA_cli_df <- readr::read_tsv("data/001-raponi2006_public_raponi2006_public_clinicalMatrix.gz")

# 2.R built-in data - mtcars
head(mtcars)

#| label: fig-mtcarsdata
#| fig-cap: "Take mtcars data as an example"
#| out.width: "95%"
#| warning: false

# Data Preparation
counts1 <- table(mtcars$cyl)
counts1 <- as.data.frame(counts1)
names(counts1)[names(counts1) == "Var1"] <- "cyl"
counts1$fraction = counts1$Freq / sum(counts1$Freq)
counts1$ymax = cumsum(counts1$fraction)
counts1$ymin = c(0, head(counts1$ymax, n=-1))
counts1$labelPosition <- (counts1$ymax + counts1$ymin) / 2
counts1$label <- paste0(counts1$T, "\n value: ", counts1$Freq)
p <- ggplot(counts1, aes(ymax=ymax, ymin=ymin, xmax=4, xmin=3, fill=cyl)) +
  geom_rect() +
  coord_polar(theta="y") + 
  xlim(c(2, 4)) 

p

#| label: fig-thickmtcars
#| fig-cap: "Take mtcars data as an example"
#| out.width: "95%"
#| warning: false

p <- ggplot(counts1, aes(ymax=ymax, ymin=ymin, xmax=4, xmin=3, fill=cyl)) +
  geom_rect() +
  geom_text( x=1.5, aes(y=labelPosition, label=label, color=cyl), size=6) + # X indicates whether the label position is inside or outside the loop.
  scale_fill_brewer(palette="Set2") +
  scale_color_brewer(palette="Set2") +
  coord_polar(theta="y") +
  xlim(c(-1, 4)) +
  theme_void() +
  theme(legend.position = "none")

p