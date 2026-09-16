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

#| label: fig7mtcars
#| fig-cap: "Taking mtcars data as an example"
#| out.width: "95%"
#| warning: false
#| eval: false

# plot
myplot <- ggplot(
  data = mtcars_db,
  mapping = aes(
    x = disp, y = qsec,
    tooltip = carname, data_id = carname
  )
) +
  geom_point_interactive(
    size = 3, hover_nearest = TRUE
  )

# Convert images into interactive formats
interactive_plot <- girafe(ggobj = myplot)
interactive_plot