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

#| label: fig17barline
#| fig-cap: "Line chart + histogram"
#| out.width: "95%"
#| warning: false

# Line chart + histogram
data_double <- economics[1:60, c(1, 4, 5)]

p <- ggplot(data_double, aes(x = date)) +
  geom_bar(aes(y = psavert), stat = "identity", fill = "#69b3a2") + # Drawing a bar chart
  geom_line(aes(y = uempmed * 3), color = "blue") + # Draw a line graph
  xlab("") +
  scale_y_continuous(
    name = "psavert",
    sec.axis = sec_axis(transform = ~ . / 3, name = "uempmed")
  ) +
  theme(
    axis.title.y = element_text(color = "#69b3a2", size = 13),
    axis.title.y.right = element_text(color = "blue", size = 13),
    legend.position = "none"
  )

p