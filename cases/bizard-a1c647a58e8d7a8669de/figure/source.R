# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# 1.iris data
data <- iris

head(data)

# 2.economics data
# (1) Using economics data directly to draw graphs
# (2) Processing economics data to draw time series graphs
data_economics <- economics[,c(1, 4, 5)] %>%
  filter(grepl("-12-01", date)) %>%           # Select only December data for plotting
  mutate(date = gsub("-.*", "", date)) %>%    # Only keep the year
  slice(1:25) %>%                             # Choose the first 25 years
  arrange(date)                               # Sort

head(data_economics)

# 3.Automatically generate data (for log transformation of the y-axis).
data_create <- data.frame(
  x = seq(11, 100),
  y = seq(11, 100) / 2 + rnorm(90)
)

head(data_create)

# 4.Glucose level (used to emphasize specific line segments)
data_glucose <- read.csv("data/001-Dexcom_001.csv.gz", header = T)

# Glucose value data processing
data_glucose <- data_glucose[,c(2, 8)] %>%
  slice(1:102) %>%
  setNames(c("V1", "V2")) %>%
  filter(!is.na(V2) & V1 != "") %>%     # Remove na
  mutate(V3 = rep(1:30, times = 3),     # Divided into 3 stages
         group = rep(c("stage one", "stage two", "stage three"), each = 30))

head(data_glucose)

#| label: fig10Arror
#| fig-cap: "Timing connection + arrow"
#| out.width: "95%"
#| warning: false

# Timing connection + arrow
p <- ggplot(data_economics, aes(x = psavert, y = uempmed)) +
  geom_point(shape = 17, size = 1.5, color = "blue") +
  geom_text(
    label = data_economics$date, nudge_x = 0,
    nudge_y = -0.1, size = 5
  ) +
# Use `geom_segment()` to draw a line segment.
  geom_segment(
    aes(
      xend = c(tail(psavert, n = 24), NA),
      yend = c(tail(uempmed, n = 24), NA)
    ),
    linewidth = 1, arrow = arrow(length = unit(0.5, "cm"))
  )

p

#| label: fig19alpha
#| fig-cap: "De-emphasize specific line segments"
#| out.width: "95%"
#| warning: false

# Fading out specific line segments using the unhighlighted_params parameter
p <- ggplot(data_glucose) +
  geom_line(aes(V3, V2, color = group), linewidth = 1) +
  gghighlight(max(V2) > 125, label_key = group, 
    unhighlighted_params = list(
      linewidth = 0.3,
      colour = alpha("blue", 0.7),
      linetype = "dashed"
    )
  ) +
  xlab("Observation time") +
  ylab("Value of glucose")

p