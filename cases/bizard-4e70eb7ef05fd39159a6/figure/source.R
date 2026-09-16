# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

# Load data
data <- data.table::fread(jsonlite::read_json("data/001-data.json")$exampleData$textarea[[1]])
data <- as.data.frame(data)

# Convert data structure
dd <- datadist(data)
options(datadist = "dd")
## Build COX model and run nomogram
cox_res <- psm(
  data = data,
  as.formula(paste(
    sprintf("Surv(%s, %s) ~ ", colnames(data)[1], colnames(data)[2]),
    paste(colnames(data)[3:length(colnames(data))],
      collapse = "+"
    )
  )),
  # Surv(time, status) ~ age + sex + ph.ecog + ph.karno + pat.karno,
  dist = "lognormal"
)
## Build survival probability function
surv <- Survival(cox_res)
## Build quantile survival time function
med <- Quantile(cox_res)

cox_nomo <- nomogram(
  cox_res,
  fun = list(function(x) surv(365, x), function(x) surv(1095, x),
             function(x) surv(1825, x), function(x) med(lp = x)),
  funlabel = c("1-year Survival Probability",
               "3-year Survival Probability",
               "5-year Survival Probability",
               "Median Survival Time"),
  maxscale = 100
)

# View data
head(data)

#| label: fig-1nomogram
#| fig-cap: "Nomogram"
#| out.width: "95%"
#| fig-height: 9
#| fig-width: 12
#| warning: false
#| error: false
#| message: false

# Nomogram
p <- as.ggplot(function() {
  plot(cox_nomo, scale = 1)
  title(main = "Nomogram (COX)")
})

p