# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

data <- readr::read_csv(
"data/001-data.csv.gz")
head(data)

#| message: false

covid_all <- readr::read_csv(
"data/002-covid_all.csv.gz")
covid_China <- readr::read_csv(
"data/003-covid_China.csv.gz")
head(covid_all)
head(covid_China)

#| label: fig6dygraphs
#| fig-cap: "dygraphs"
#| out.width: "95%"
#| warning: false
#| eval: false

# When processing data, it's important to convert the time data into XTS time series data.
covid_China$time <- as.Date(covid_China$time, format = "%Y-%m-%d")
don <- xts(x = covid_China$count, order.by = covid_China$time)

# plot
p <- dygraph(don) %>%
  dyOptions(labelsUTC = TRUE, fillGraph=TRUE, 
            fillAlpha=0.1, drawGrid = FALSE, colors="#D8AE5A") %>%
  dyRangeSelector() %>%
  dyCrosshair(direction = "vertical") %>%
  dyHighlight(highlightCircleSize = 5, 
              highlightSeriesBackgroundAlpha = 0.2, 
              hideOnMouseOut = FALSE)  %>%
  dyRoller(rollPeriod = 1)

p

#| label: fig12save
#| fig-cap: "Save interactive charts to .PNG and .HTML formats."
#| out.width: "95%"
#| warning: false
#| message: false
#| eval: false

# Save as HTML
saveWidget(p, file="myFile.html")

# Save as PNG
webshot::install_phantomjs()
webshot("paste_your_html_here" , "output.png", delay = 0.2 , cliprect = c(440, 0, 1000, 10))