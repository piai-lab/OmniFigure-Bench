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

#| message: false

mtcars_db <- rownames_to_column(mtcars, var = "carname")
head(mtcars_db)

#| label: fig8merge
#| fig-cap: "Merge charts"
#| out.width: "95%"
#| warning: false
#| message: false
#| eval: false

# plot1
scatter <- ggplot(
  data = mtcars_db,
  mapping = aes(
    x = disp, y = qsec,
    tooltip = carname, data_id = carname
  )
) +
  geom_point_interactive(
    size = 3, hover_nearest = TRUE
  ) +
  labs(
    title = "Displacement vs Quarter Mile",
    x = "Displacement", y = "Quarter Mile"
  ) +
  theme_bw()

# plot2
bar <- ggplot(
  data = mtcars_db,
  mapping = aes(
    x = reorder(carname, mpg), y = mpg,
    tooltip = paste("Car:", carname, "<br>MPG:", mpg),
    data_id = carname
  )
) +
  geom_col_interactive(fill = "skyblue") +
  coord_flip() +
  labs(
    title = "Miles per Gallon by Car",
    x = "Car", y = "Miles per Gallon"
  ) +
  theme_bw()

# Merge two charts
combined_plot <- scatter + bar +
  plot_layout(ncol = 2)

# Convert images into interactive formats
interactive_plot_match <- girafe(ggobj = combined_plot)

# Options for setting interactive charts
interactive_plot_match <- girafe_options(
  interactive_plot_match,
  opts_hover(css = "fill:cyan;stroke:black;cursor:pointer;"),
  opts_selection(type = "single", css = "fill:red;stroke:black;")
)

interactive_plot_match

#| label: fig9CSS
#| fig-cap: "Customize interactive charts using CSS"
#| out.width: "95%"
#| warning: false
#| message: false
#| eval: false

# plot
plot <- covid_all %>%
  ggplot(mapping = aes(
    x = time,
    y = count,
    color = location,
    tooltip = location,
    data_id = location
  )) +
  geom_line_interactive(hover_nearest = TRUE) +
  theme_classic()

# Convert images into interactive formats
interactive_plot_line <- girafe(ggobj = plot)

interactive_plot_line