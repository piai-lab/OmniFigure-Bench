# Standard inputs materialized by OmniFigure Corpus 1.13.0.
sessioninfo::session_info("attached")

## Loading data
clinical <- readr::read_tsv("data/001-TCGA-LIHC.clinical.tsv.gz")
LIHC <- cbind(clinical$sample,clinical[,c('gender.demographic',
                                             'vital_status.demographic',
                                             'days_to_death.demographic',
                                             'age_at_index.demographic',
                                             'ajcc_pathologic_stage.diagnoses')])
colnames(LIHC) <- c('bcr_patient_barcode','gender','status','time','age','stage')
table(LIHC$status)
LIHC <- LIHC[LIHC$status != 'Not Reported',]
LIHC$status <- as.numeric(ifelse(LIHC$status=='Dead','2','1') ) # Death is 2 in nomogram

#| label: fig-1.1BasicNomogram
#| fig-cap: "Basic Nomogram"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 10
#| fig-height: 5

# Basic Nomogram
dd=datadist(LIHC)
options(datadist="dd")
## Build a logist model and draw a nomogram
f1 <- lrm(status ~ age + gender + stage , data =  LIHC)
nom <- nomogram(f1, fun=plogis, lp=F, funlabel="Risk")
plot(nom)

#| label: fig-1.2BasicNomogram
#| fig-cap: "Constructing a COX proportional hazards model"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 10
#| fig-height: 5

## Constructing a COX proportional hazards model
f2 <- psm(Surv(time,status) ~ age+gender+stage,data =  LIHC, dist='lognormal')
med <- Quantile(f2) # Calculate median survival time
surv <- Survival(f2) # Constructing a survival probability function
## Draw a nomogram of the median survival time of COX regression
nom <- nomogram(f2, fun=function(x) med(lp=x),funlabel="Median Survival Time")
plot(nom)

#| label: fig-1.3BasicNomogram
#| fig-cap: "Predict 3-5 year survival probability"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 10
#| fig-height: 5

## The time unit of LIHC data is "days". Here we plot the 3-year and 5-year survival probabilities.
nom <- nomogram(f2, fun=list(function(x) surv(1095, x),
                             function(x) surv(1825, x),
                             function(x) med(lp=x)),
                funlabel=c("3-year Survival Probability", "5-year Survival Probability","Median Survival Time"))
plot(nom, xfrac=.2)

#| label: fig-2.1BeautifyNomogram
#| fig-cap: "Beautify Nomogram1"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 10
#| fig-height: 5
#| eval: false

# Displays logistic regression, supports "lm", "glm", "coxph", "survreg" and "negbin"
## Plot a logistic regression, showing odds scale and confidence interval
lihcglm <- glm(status ~ age + gender + stage, data=LIHC )
regplot(lihcglm, 
        observation=LIHC[1,], 
        odds=TRUE, 
        interval="confidence")

#| label: fig-2.2BeautifyNomogram
#| fig-cap: "Beautify Nomogram2"
#| out.width: "95%"
#| warning: false
#| message: false
#| fig-width: 10
#| fig-height: 5

lihccox <- coxph(formula = Surv(time,status) ~ age+gender+stage , data = LIHC)
regplot(lihccox,
        observation=LIHC[2,], # Scoring and displaying the indicators of observation 2 on the nomogram
        failtime = c(1095,1825),# Predict 3-year and 5-year mortality risk, the unit here is day
        prfail = TRUE, # TRUE is required in cox regression
        showP = T, # Whether statistical differences are shown
        droplines = F, # Observation 2 Example Scoring Whether to Draw a Line
        interval="confidence") # Displaying credible intervals for observations