# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set(
   warning = FALSE,
   message = FALSE,
   fig.align = "center"
)

library(tidyverse)
library(showtext)
library(ggiraph)

# Load the data
fedes <- read.csv("data/001-5_diverging.csv.gz", encoding = "UTF-8")

# Data wrangling
fedes_clean <- fedes %>%
   mutate(diferencia = ((mujeres / total) * 100) - ((hombres / total) * 100)) %>%
   pivot_longer(cols = c("hombres", "mujeres"), names_to = "sexo", values_to = "federados") %>%
   mutate(proporcion = federados / total)

# Convert sport names to title case
fedes_clean$deporte <- str_to_sentence(fedes_clean$deporte, locale = "es")

# Create rectangles for Mekko chart
fedes_mosaic <- fedes_clean %>%
   group_by(deporte) %>%
   mutate(
      prop_federados = federados / sum(federados),
      tot_group = sum(federados)
   ) %>%
   ungroup() %>%
   arrange(diferencia)

fedes_mosaic2 <- fedes_mosaic %>%
   group_by(sexo) %>%
   arrange(desc(diferencia)) %>%
   mutate(
      ymax = cumsum(tot_group) / sum(tot_group),
      ymin = (ymax - (tot_group / sum(tot_group)))
   ) %>%
   ungroup() %>%
   group_by(deporte) %>%
   arrange(desc(sexo)) %>%
   mutate(
      xmax = cumsum(prop_federados),
      xmin = xmax - prop_federados,
      data_id = paste0(deporte, sexo), # For interactivity
      tooltip = paste0(
         "<b>", as.character(deporte), "</b>", "<br>",
         sexo, ": ", "<b>", round(proporcion * 100, 1), "</b>", "%<br>",
         "Total federados/as: ", federados, "<br>"
      )
   )

# Plotting the chart
p1 <- ggplot(fedes_mosaic2) +
   geom_rect_interactive(aes(
      ymin = ymin, ymax = ymax, xmin = xmin, xmax = xmax, fill = sexo,
      data_id = data_id, tooltip = tooltip
   ), colour = "white", size = 0.1) +
   labs(
      fill = NULL, colour = NULL,
      title = "Deporte federado en España",
      subtitle = "Licencias federadas según sexo. El ancho de la barra\n indica el peso de cada deporte sobre el total",
      caption = "Fuente: Consejo Superior de Deportes, año 2022. / Laura Navarro"
   ) +
   theme_minimal() +
   scale_fill_manual(values = c("#D6DAC8", "#824D74")) +
   scale_x_continuous(labels = c("0.00" = "0%", "0.25" = "25%", "0.50" = "50%", "0.75" = "75%", "1.00" = "100%")) +
   theme(
      text = element_text(),
      legend.position = "top",
      plot.title = element_text(hjust = 0.5, size = 24),
      plot.subtitle = element_text(hjust = 0.5, size = 12, color = "darkgrey"),
      plot.caption = element_text(color = "grey", hjust = 0.5, size = 12, margin = margin(20, 0, 0, 0)),
      plot.margin = margin(1, 1, 1.5, 1.2, "cm"),
      axis.text.y = element_blank(),
      panel.grid.major.y = element_blank(),
      panel.grid.minor.y = element_blank(),
      axis.text.x = element_text(size = 12),
      axis.title.x = element_blank(),
      axis.title.y = element_blank()
   )

p1