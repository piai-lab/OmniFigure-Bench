# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE)

library(ggplot2)
library(ggiraph)


mtcars_db <- read.csv(gzfile("data/001-mtcars_db.gz"), check.names=FALSE)

myplot <- ggplot(
  data = diamonds,
  mapping = aes(x = color, fill = cut, data_id = cut)
) +
  theme_minimal() +
  geom_bar_interactive(
    aes(tooltip = sprintf("%s: %.0f", fill, after_stat(count))),
    size = 3
  )

interactive_plot <- girafe(ggobj = myplot)
htmltools::save_html(interactive_plot, "../HtmlWidget/ggiraph-1.html")

library(ggiraph)
library(tidyverse)

mtcars_db <- rownames_to_column(mtcars, var = "carname")

myplot <- ggplot(
  data = mtcars_db,
  mapping = aes(
    x = disp, y = qsec,
    # here we add interactive aesthetics
    tooltip = carname, data_id = carname
  )
) +
  geom_point_interactive(
    size = 3, hover_nearest = TRUE
  )

interactive_plot <- girafe(ggobj = myplot)
htmltools::save_html(interactive_plot, "../HtmlWidget/ggiraph-2.html")

library(ggiraph)
library(tidyverse)
library(patchwork)

mtcars_db <- rownames_to_column(mtcars, var = "carname")

# First plot: Scatter plot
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

# Second plot: Bar plot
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

# Combine the plots using patchwork
combined_plot <- scatter + bar +
  plot_layout(ncol = 2)

# Create a single interactive plot with both subplots
interactive_plot <- girafe(ggobj = combined_plot)

# Set options for the interactive plot
interactive_plot <- girafe_options(
  interactive_plot,
  opts_hover(css = "fill:cyan;stroke:black;cursor:pointer;"),
  opts_selection(type = "single", css = "fill:red;stroke:black;")
)

htmltools::save_html(interactive_plot, "../HtmlWidget/ggiraph-3.html")

library(ggiraph)
library(tidyverse)
library(ggplot2)
library(hrbrthemes)
library(viridis)
library(scales)

# Prepare data
mtcars_db <- rownames_to_column(mtcars, var = "carname") %>%
  mutate(efficiency = ifelse(mpg > mean(mpg), "Above Average", "Below Average"))

# Create the plot
barplot <- ggplot(
  data = mtcars_db,
  mapping = aes(
    x = reorder(carname, mpg),
    y = mpg,
    tooltip = paste(
      "<strong>Car:</strong>", carname,
      "<br><strong>MPG:</strong>", round(mpg, 1),
      "<br><strong>Horsepower:</strong>", hp,
      "<br><strong>Weight:</strong>", wt, "tons"
    ),
    data_id = carname,
    fill = mpg,
    color = efficiency
  )
) +
  geom_col_interactive(width = 0.7) +
  coord_flip() +
  scale_fill_viridis(option = "C") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1))) +
  labs(title = "Miles per Gallon by Car") +
  theme_ipsum(base_size = 14, plot_title_size = 22) +
  theme(
    legend.position = "none",
    panel.grid.major.y = element_blank(),
    axis.text.y = element_text(size = 10),
    panel.background = element_rect(fill = "white")
  )

# Create interactive plot
interactive_plot <- girafe(
  ggobj = barplot,
  width_svg = 10,
  height_svg = 8,
  options = list(
    opts_hover(css = "fill:#6f1d1b;"),
    opts_hover_inv(css = "opacity:0.3;"),
    opts_selection(type = "multiple", css = "fill:#FF851B;stroke:black;"),
    opts_toolbar(saveaspng = FALSE, position = "topright", delay_mouseout = 10000),
    opts_tooltip(
      css = "background-color:black;color:white;padding:30px;border-radius:10px;box-shadow:10px 10px 10px rgba(0,0,0,0.3);font-family:Arial;font-size:20px;",
      opacity = 0.9,
      use_fill = TRUE
    ),
    opts_sizing(rescale = TRUE),
    opts_zoom(max = 2)
  )
)

# Save the plot
htmltools::save_html(interactive_plot, "../HtmlWidget/ggiraph-4.html")