# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# 1.economics dataset
data <- economics[1:60, c(1, 4)]

head(data)

data_double <- economics[1:60, c(1, 4, 5)]   # This data is used for subplot merging and dual y-axis.

head(data_double)

# 2.Quantitative dehydration estimation data
data_water <- read.csv("data/001-dehydration_estimation.csv.gz", header = T)

axis_name <- colnames(data_water)[c(5, 8)]        # Record column names
data_water <- data_water %>%                      # Select 2 sets of data
  slice(c(19:27, 46:54)) %>%
  select(c(1, 5, 8)) %>%        
  setNames(c("V1", "V2", "V3")) %>%               # Change column name
  mutate(V4 = case_when(V1 == 3 ~ "people1",      # Column V4 serves as category labels.
                        V1 == 6 ~ "people2"))

head(data_water)

#| label: fig8annotate
#| fig-cap: "Notes and separators"
#| out.width: "95%"
#| warning: false

# Notes and separators
p <- ggplot(data, aes(x = date, y = psavert)) +
  geom_line() +
  xlab("") + 
  geom_point() + 
  scale_x_date(date_labels = "%Y/%m",date_breaks = "3 month")+
  theme(axis.text.x = element_text(angle = 60, hjust = 1))+
# Comment text
  annotate(geom="text",x=as.Date("1971-06-01"),y=14.7,label="MAX of pasavert")+
# Comment points
  annotate(geom="point",x=as.Date("1971-06-01"),y=14.7,color="red")+
# Add horizontal line
  geom_hline(yintercept=13.5,color="blue")

p