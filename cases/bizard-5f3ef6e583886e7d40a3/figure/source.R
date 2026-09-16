# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| message: false

# TCGA-BRCA.survival.tsv
tcga_brca_survival <- readr::read_tsv("data/001-TCGA-BRCA.survival.tsv.gz")

tcga_brca_filtered <- tcga_brca_survival %>%
  filter(OS.time <= 2000) %>%
  mutate(month = floor(OS.time / 30))

monthly_death_counts <- tcga_brca_filtered %>%
  filter(OS == 1) %>%
  group_by(month) %>%
  summarise(deaths = n())

# AirPassengers
AirPassengers <- read.csv(gzfile("data/002-AirPassengers.gz"), check.names=FALSE)
air_passenger_data <- as.data.frame(AirPassengers)

air_passenger_data$Month <- rep(month.name, 12)
air_passenger_data$Year <- rep(1949:1960, each=12)
air_passenger_data$x <- as.numeric(air_passenger_data$x)

air_passenger_long <- air_passenger_data %>%
  gather(key = "Variable", value = "Value", -Year, -Month)

air_passenger_percentage <- air_passenger_long %>%
  group_by(Year) %>%
  mutate(Percentage = Value / sum(Value) * 100) # Calculate the percentage for each month

air_passenger_time_series <- data.frame(datetime = time(AirPassengers), count = as.vector(AirPassengers))

air_passenger_time_series$datetime <- as.Date(air_passenger_time_series$datetime)
air_passenger_xts <- xts(x = air_passenger_time_series$count, order.by = air_passenger_time_series$datetime) # Creating an XTS object

#| label: fig1BasicPlot
#| fig-cap: "Basic area plot"
#| out.width: "95%"
#| warning: false

# Basic area plot
p <- ggplot(monthly_death_counts, aes(x = month, y = deaths)) +
  geom_area() +
  labs(title = "Cumulative Deaths Over Time",
       x = "Months",
       y = "Number of Deaths")

p

#| label: fig2Custom
#| fig-cap: "Custom area plot"
#| out.width: "95%"
#| warning: false

# Custom area plot
p <- ggplot(monthly_death_counts, aes(x = month, y = deaths)) +
  geom_area(fill="#69b3a2", alpha=0.4) +
  geom_line(color="#69b3a2", size=1.2) +
  geom_point(size=3, color="#69b3a2") +
  theme_ipsum() +
  labs(title = "Cumulative Deaths Over Time",
       x = "Months",
       y = "Number of Deaths")

p

#| label: fig3Color
#| fig-cap: "Add gradient colors"
#| out.width: "95%"
#| warning: false

# Add gradient colors
p <- ggplot(monthly_death_counts, aes(x = month, y = deaths)) +  
  geom_area() +  
  labs(title = "Cumulative Deaths Over Time",       
      x = "Months",       
      y = "Number of Deaths") +  
  geom_area_pattern(data = monthly_death_counts, 
                    pattern = "gradient", 
                    pattern_fill = "white",
                    pattern_fill2 = "red")

p

#| label: fig4gradient
#| fig-cap: "Gradient colors with transparency"
#| out.width: "95%"
#| warning: false

# Gradient colors with transparency
p <- ggplot(monthly_death_counts, aes(x = month, y = deaths)) +
  geom_area_pattern(data = monthly_death_counts, 
                  pattern = "gradient",
                  fill = "#00000010",
                  pattern_fill  = "#00000010",
                  pattern_fill2 = "blue")

p

#| label: fig5hrbrthemes
#| fig-cap: "Fully customized area map with gradient"
#| out.width: "95%"
#| warning: false

# Fully customized area map with gradient
p <- ggplot(monthly_death_counts, aes(x = month, y = deaths)) +
  geom_area_pattern(data = monthly_death_counts,
                    pattern = "gradient", 
                    fill = "#00000000",
                    pattern_fill  = "#00000000",
                    pattern_fill2 = "magenta") + 
  geom_line(data = monthly_death_counts, colour = "black", linewidth = 0.8) +
  geom_point(shape = 16, size = 4.5, colour = "purple") +
  geom_point(shape = 16, size = 2.5, colour = "white") +
  ggtitle("Cumulative Deaths Over Time") + 
  theme_bw() +
  theme(plot.title = element_text(size = 14),
        panel.border       = element_blank(),
        axis.line.x        = element_line(),
        text               = element_text(size = 12),
        axis.ticks         = element_blank(),
        axis.text.y        = element_text(margin = margin(0,15,0,0, unit = "pt"))) +
  scale_alpha_identity() + labs(x="",y="")

p

#| label: fig6polygon
#| fig-cap: "Drawing area plots using basic R"
#| out.width: "95%"
#| warning: false

plot(monthly_death_counts$month, monthly_death_counts$deaths, col=rgb(0.2,0.1,0.5,0.9), type="o", lwd=3,
     xlab="Months", ylab="Number of Deaths", pch=20, main="Cumulative Deaths Over Time")

polygon(
  x = c(min(monthly_death_counts$month), monthly_death_counts$month,
        max(monthly_death_counts$month)), # Close x-boundary
  y = c(0, monthly_death_counts$deaths, 0), # Close y-boundary
  col = rgb(0.2, 0.1, 0.5, 0.2),
  border = FALSE) # Use polygon() to fill the area.

#| label: fig7polygon
#| fig-cap: "Basic stacked area diagram"
#| out.width: "95%"
#| warning: false

p <- ggplot(air_passenger_long, aes(x = Year, y = Value, fill = Month)) +
  geom_area() +
  labs(title = "Monthly Air Passengers (Stacked Area Chart)", 
       x = "Year", y = "Number of Passengers") +
  theme_minimal()

p

#| label: fig8order
#| fig-cap: "Controlling the stacking order in ggplot2"
#| out.width: "95%"
#| warning: false

# Sort by month
air_passenger_data$Month <- factor(air_passenger_data$Month, levels = month.name) # Convert the Month column into ordered factors.

air_passenger_long <- air_passenger_data %>%
  gather(key = "Variable", value = "Value", -Year, -Month)

p <- ggplot(air_passenger_long, aes(x = Year, y = Value, fill = Month)) +
  geom_area() +
  labs(title = "Monthly Air Passengers", 
       x = "Year", y = "Number of Passengers") +
  theme_minimal()

p

#| label: fig9Month
#| fig-cap: "Sort alphabetically"
#| out.width: "95%"
#| warning: false

# Sort alphabetically
myLevels <- levels(factor(air_passenger_long$Month)) 
air_passenger_long$Month <- factor(air_passenger_long$Month, levels = sort(myLevels))

p <- ggplot(air_passenger_long, aes(x = Year, y = Value, fill = Month)) +
  geom_area() +
  labs(title = "Monthly Air Passengers",
       x = "Year", y = "Number of Passengers") +
  theme_minimal()

p

#| label: fig10Year
#| fig-cap: "Sort by value for a specific year (e.g., 1949)"
#| out.width: "95%"
#| warning: false

# Sort by value for a specific year (e.g., 1949)
myLevels_value <- air_passenger_long %>%
  filter(Year == 1949) %>%  
  arrange(Value) 

air_passenger_long$Month <- factor(air_passenger_long$Month, levels = myLevels_value$Month)

p <- ggplot(air_passenger_long, aes(x = Year, y = Value, fill = Month)) +
  geom_area() +
  labs(title = "Monthly Air Passengers (Sorted by 1949 Values)",
       x = "Year", y = "Number of Passengers") +
  theme_minimal()

p

#| label: fig11Custom
#| fig-cap: "Custom styles"
#| out.width: "95%"
#| warning: false

p <- ggplot(air_passenger_long, aes(x = Year, y = Value, fill = Month)) +
  geom_area(alpha=0.6 , size=.5, colour="white") +
  scale_fill_viridis(discrete = T) +
  theme_ipsum() + 
  ggtitle("Monthly Air Passengers")

p

#| label: fig12Ration
#| fig-cap: "proportional stacked area diagram"
#| out.width: "95%"
#| warning: false

p <- ggplot(air_passenger_percentage, aes(x = Year, y = Percentage, fill = Month)) +
  geom_area(alpha = 0.6, size = 1, colour = "black") +
  labs(title = "Monthly Air Passengers",
       x = "Year", y = "Percentage of Passengers") +
  theme_minimal()

p