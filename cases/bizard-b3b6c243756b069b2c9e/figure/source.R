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

# Load taxonomy example data
sample_dice_data1 <- read.csv(gzfile("data/002-sample_dice_data1.gz"), check.names=FALSE)
toy_data <- sample_dice_data1

# View the data
head(toy_data)

#| label: fig-2AdvancedDice
#| fig-cap: "Advanced Dice Plot with continuous color and size mapping"
#| out.width: "95%"
#| fig-height: 6
#| fig-width: 8
#| warning: false

# Calculate scale parameters
lo <- floor(min(toy_data$lfc, na.rm = TRUE))
up <- ceiling(max(toy_data$lfc, na.rm = TRUE))
mid <- (lo + up) / 2

minsize <- floor(min(-log10(toy_data$q), na.rm = TRUE))
maxsize <- ceiling(max(-log10(toy_data$q), na.rm = TRUE))
midsize <- ceiling(quantile(-log10(toy_data$q), c(0.5), na.rm = TRUE))

# Create advanced dice plot
p2 <- ggplot(toy_data, aes(x = specimen, y = taxon)) +
  geom_dice(
    aes(
      dots   = disease,
      fill   = lfc,
      size   = -log10(q),
      width  = 0.5,
      height = 0.5
    ),
    show.legend = TRUE,
    ndots       = length(unique(toy_data$disease)),
    x_length    = length(unique(toy_data$specimen)),
    y_length    = length(unique(toy_data$taxon))
  ) +
  scale_fill_gradient2(
    low      = "#40004B",
    high     = "#00441B",
    mid      = "white",
    na.value = "white",
    limit    = c(lo, up),
    midpoint = mid,
    name     = "Log2FC"
  ) +
  scale_size_continuous(
    limits = c(minsize, maxsize),
    breaks = c(minsize, midsize, maxsize),
    labels = c(10^minsize, 10^-midsize, 10^-maxsize),
    name   = "q-value"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    axis.text.y = element_text(size = 10),
    legend.text = element_text(size = 10)
  ) +
  labs(
    x = "Specimen",
    y = "Taxon"
  )

p2

#| label: fig-3ThemedDice
#| fig-cap: "Dice Plot with custom theme"
#| out.width: "95%"
#| fig-height: 5
#| fig-width: 7
#| warning: false

# Create dice plot with theme_dice()
p3 <- ggplot(df_dice, aes(x = miRNA, y = Compound)) +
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
  theme_dice() +
  labs(
    title = "miRNA Dysregulation Across Compounds and Organs",
    x = "miRNA",
    y = "Compound"
  )

p3