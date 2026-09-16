# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# data_WorldPhones
data_WorldPhones <- as.data.frame(WorldPhones)
data_WorldPhones <- rownames_to_column(data_WorldPhones,"year")
data_WorldPhones <- data_WorldPhones %>%
  gather(key = "area",value = "Phones",-"year" )
data_WorldPhones$year <- as.numeric(data_WorldPhones$year)

# data_USPersonalExpenditure
data_USPersonalExpenditure <- USPersonalExpenditure
data_USPersonalExpenditure <- as.data.frame(data_USPersonalExpenditure)
data_USPersonalExpenditure <- rownames_to_column(data_USPersonalExpenditure,"type")
data_USPersonalExpenditure <- data_USPersonalExpenditure %>%
  gather(key = "year",value = "expense",-"type" )
data_USPersonalExpenditure$year <- as.numeric(data_USPersonalExpenditure$year)

# data_baby
data_baby <- babynames %>% 
  filter(name %in% c("Ashley", "Amanda", "Jessica", "Patricia", "Linda", "Deborah",   "Dorothy", "Betty", "Helen")) %>%
  filter(sex=="F")

# data_covi19
data_covi19 <- readr::read_csv("data/001-data_covi19.csv.gz")
data_covi19$date <- c(6:12)
data_covi19 <- gather(data_covi19, key = "area", value = "cases", 2:7)

#| label: fig1BasicPlot
#| fig-cap: "Basic stacked area diagram"
#| out.width: "95%"
#| warning: false

# Basic stacked area diagram----
options(scipen = 20) # Do not use scientific notation
p <- ggplot(data_WorldPhones, aes(x=year, y=Phones, fill=area)) + 
  geom_area()+
  scale_y_continuous(limits = c(0, 150000),
                     breaks = seq(0, 150000,50000))

p

#| label: fig2cov19
#| fig-cap: "COVID-19 infection data"
#| out.width: "95%"
#| warning: false

p <- ggplot(data_covi19, aes(x=date , y=cases, fill=area)) + 
  geom_area() +
  scale_y_continuous() +
  theme(plot.title = element_text(hjust = 0.5)) +
  labs(x="month") +
  ggtitle("Number of COVID-19 infections in various regions in the second half of 2020")

p

#| label: fig3USPersonalExpenditure
#| fig-cap: "Take the `USPersonalExpenditure` dataset as an example"
#| out.width: "95%"
#| warning: false
#| message: false

# Calculate data percentage
data_USPersonalExpenditure1 <- data_USPersonalExpenditure  %>%
  group_by(year, type) %>%
  summarise(n = sum(expense)) %>%
  mutate(percentage = n / sum(n))

# plot
p <- ggplot(data_USPersonalExpenditure1, aes(x=year, y=percentage, fill=type)) + 
  geom_area(alpha=0.8 , size=0.1, colour="black")

p

#| label: fig4covi19_percent
#| fig-cap: "COVID-19 infection data"
#| out.width: "95%"
#| warning: false
#| message: false

# Calculate data percentage
data_covi19_percent <- data_covi19  %>%
  group_by(date, area) %>%
  summarise(n = sum(cases)) %>%
  mutate(percentage = n / sum(n))

# plot
p <- ggplot(data_covi19_percent, aes(x=date, y=percentage, fill=area)) + 
  geom_area(alpha=0.8 , size=0.1, colour="black") +
  theme(plot.title = element_text(hjust = 0.5)) +
  labs(x="month") +
  ggtitle("Stacked chart of percentage of COVID-19 infections in various regions during the second half of 2020")

p

#| label: fig5Custom
#| fig-cap: "Customization"
#| out.width: "95%"
#| warning: false
#| message: false

# Customization----
p <- ggplot(data_USPersonalExpenditure, aes(x=year, y=expense, fill=type)) + 
  geom_area(alpha=0.6 , size=.5, colour="white") +
  scale_fill_viridis(discrete = T) + # Use color levels
  theme_ipsum() + 
  ggtitle("Categories of U.S. personal spending (in billions of dollars)") # Set title

p

#| label: fig6plotly
#| fig-cap: "Interactive stacked area map"
#| out.width: "95%"
#| warning: false
#| message: false

# Interactive stacked area plot (plotly)----
# plot
p1 <- data_baby %>% 
  ggplot( aes(x=year, y=n, fill=name, text=name)) +
  geom_area( ) +
  scale_fill_viridis(discrete = TRUE) +
  theme(legend.position="none") +
  ggtitle("Popularity of American Names over the Past Thirty Years") +
  theme_ipsum() +
  theme(legend.position="none")

# Convert into interactive graphics
p_inter1 <- ggplotly(p1, tooltip="text")
p_inter1