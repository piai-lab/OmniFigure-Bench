# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Data writing: one column for grouping, one column for values.
data <- data.frame(
  group = c("I", "II", "III", "IV", "NA"),
  value = c(402, 955, 1252, 3343, 3567)
)

head(data)

#| label: fig7Out
#| fig-cap: "Place the label outside the pie chart"
#| out.width: "95%"
#| warning: false

# The code for calculating percentage labels and label positions remains unchanged.
# 1.Calculate the label position (same as above).
data$label_loc <- NA 
for (i in 1:length(data$group)) { 
  locate <- data$value[i] / 2 
if (i < length(data$group)) {
    for (j in (i + 1):length(data$group)) {
      locate <- locate + data$value[j]
    }
  }
  data$label_loc[i] <- locate 
}
# 2.Calculate percentage
data$label <- NA 
sum <- sum(data$value) 
for (i in 1:length(data$group)) {
  data$label[i] <- paste0(round(data$value[i] / sum * 100, 1), "%")
}

# Adjusting the x-value in geom_text() will move the label inward (decreasing the x-value) or outward (increasing the x-value).

data <- read.csv(gzfile("data/001-data.gz"), check.names=FALSE)

p <- ggplot(data, aes(x = "", y = value, fill = group)) +
  geom_col() +
  coord_polar(theta = "y") +
  theme_void() +
  geom_text(aes(x = rep_len(1.6, length(group)), y = label_loc, label = label))
p