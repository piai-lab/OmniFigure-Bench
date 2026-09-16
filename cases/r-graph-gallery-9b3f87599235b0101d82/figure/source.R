# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(warning = FALSE, message = FALSE)

library(chorddiag)
m <- matrix(
   c(
      11975, 5871, 8916, 2868,
      1951, 10048, 2060, 6171,
      8010, 16145, 8090, 8045,
      1013, 990, 940, 6907
   ),
   byrow = TRUE,
   nrow = 4, ncol = 4
)
groupNames <- c("black", "blonde", "brown", "red")
groupColors <- c("#000000", "#FFDD89", "#957244", "#F26223")
interactive_plot <- chorddiag(m, groupNames = groupNames, groupColors = groupColors)

htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord-quickstart.html")

library(chorddiag)

m <- matrix(
   c(
      11975, 5871, 8916, 2868,
      1951, 10048, 2060, 6171,
      8010, 16145, 8090, 8045,
      1013, 990, 940, 6907
   ),
   byrow = TRUE,
   nrow = 4, ncol = 4
)
groupNames <- c("black", "blonde", "brown", "red")

interactive_plot <- chorddiag(m, groupNames = groupNames)

# Save the plot as an HTML file
htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord_diagram-1.html")

custom_colors <- c("#1f77b4", "#ff7f0e", "#2ca02c", "#d62728")
interactive_plot <- chorddiag(m, groupNames = groupNames, groupColors = custom_colors)

htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord_diagram-2.html")

interactive_plot <- chorddiag(m,
   groupNames = groupNames,
   margin = 100,
   groupThickness = 0.2,
   groupPadding = 3
)

htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord_diagram-3.html")

interactive_plot <- chorddiag(m,
   groupNames = groupNames,
   groupnamePadding = 60, # put more space between the group names and the diagram
   groupnameFontsize = 25 # increase the font size of the group names
)

htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord_diagram-4.html")

interactive_plot <- chorddiag(m,
   groupNames = groupNames,
   tooltipGroupConnector = " to ", # change the connector between the group names
   tooltipUnit = " people", # add a unit to the tooltip values
   precision = 2 # set the number of decimal places in the tooltip values
)

htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord_diagram-5.html")

# Load the Titanic dataset
Titanic <- read.csv(gzfile("data/001-Titanic.gz"), check.names=FALSE)

# Convert the 4D array to a 2D matrix (Class vs. Survived)
titanic_matrix <- apply(Titanic, c(1, 4), sum)

# Create the bipartite chord diagram
interactive_plot <- chorddiag(titanic_matrix,
   type = "bipartite",
   groupnameFontsize = 12,
   groupnamePadding = 10,
   tooltipGroupConnector = " in "
)

# Save the plot as an HTML file
htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord_diagram-6.html")

interactive_plot <- chorddiag(m,
   groupNames = groupNames,
   tickInterval = 2000, # set the interval between ticks
   ticklabelFontsize = 8 # set the font size of the tick labels
)

htmlwidgets::saveWidget(interactive_plot, "../HtmlWidget/chord_diagram-7.html")