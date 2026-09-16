# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load sample data from package
sample_dice_miRNA <- read.csv(gzfile("data/001-sample_dice_miRNA.gz"), check.names=FALSE)
df_dice <- sample_dice_miRNA

# View data structure
head(df_dice)

# Check data dimensions
str(df_dice)

#| label: fig-1BasicDice
#| fig-cap: "Basic Dice Plot showing miRNA regulation across compounds and organs"
#| out.width: "95%"
#| fig-height: 5
#| fig-width: 7
#| warning: false

# Define colors for regulation direction
direction_colors <- c(
  Down      = "#2166ac",
  Unchanged = "grey80",
  Up        = "#b2182b"
)

# Create basic dice plot
p1 <- ggplot(df_dice, aes(x = miRNA, y = Compound)) +
  geom_dice(
    aes(
      dots   = Organ,
      fill   = direction,
      width  = 0.8,
      height = 0.8
    ),
    show.legend = TRUE,
    ndots       = length(levels(df_dice$Organ)),
    x_length    = length(levels(df_dice$miRNA)),
    y_length    = length(levels(df_dice$Compound))
  ) +
  scale_fill_manual(values = direction_colors, name = "Regulation") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 0, hjust = 0.5),
    axis.text.y = element_text(hjust = 1),
    panel.grid  = element_blank()
  ) +
  labs(
    x = "miRNA",
    y = "Compound"
  )

p1