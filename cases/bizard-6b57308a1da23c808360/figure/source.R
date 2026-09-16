# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

#| label: fig-4.1boxplot.summary
#| fig-cap: "Key Parameters: `boxplot.summary`"
#| out.width: "95%"
#| warning: false
#| message: false

# Formatting
df <- df_complex_conditions
df$"T8" <- ifelse(df$Timepoint==8,1,0)
df$"T24" <- ifelse(df$Timepoint==24,1,0)
df$"T48" <- ifelse(df$Timepoint==48,1,0)
df$KO <- ifelse(df$KO=="TRUE",1,0)
df$DrugA <- ifelse(df$DrugA=="Yes",1,0)
# It should be noted that the UpSetR package does not support tibble data frames and needs to be converted to traditional data frames.
df <- data.frame(df[sample(360,180),c(3,4,1,2,5:7)])  # Here we randomly select half of the data for beauty

# upset plot
upset(df,
      queries = list(list(query = intersects, params = list("DrugA","T48"), active = T)),
      boxplot.summary = c("response"))

df <- read.csv(gzfile("data/001-df.gz"), check.names=FALSE)
