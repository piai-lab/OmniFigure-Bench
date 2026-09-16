# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# 1.R's built-in data - ChickWeight
## This dataset contains 50 samples in total. The dataset chick_new_2 below selects 5 representative samples with a Diet value of 1.
chick_new_1 <- subset(ChickWeight,Diet=="1")
chick_new_2 <- chick_new_1[c(1:12,144:155,73:95,156:167),]

# 2.Data on COVID-19 infections in 2020 (data source: GISAID database)
## The following data was obtained through data processing, where covid_all represents the total number of people infected with COVID-19 in different regions each month.
covid_all <- readr::read_csv(
"data/001-covid_all.csv.gz")
head(covid_all)
covid_month <- readr::read_csv(
"data/002-covid_month.csv.gz")
head(covid_month)

#| label: fig11ChickWeight
#| fig-cap: "Taking ChickWeight data as an example"
#| out.width: "95%"
#| warning: false

chick_new_2 %>% 
  ggplot(aes(Time, weight, fill = Chick, label = Chick, color = Chick)) +
  geom_area()