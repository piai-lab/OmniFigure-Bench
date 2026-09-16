# Standard inputs materialized by OmniFigure Corpus 1.13.0.
knitr::opts_chunk$set( warning=FALSE, message=FALSE)

# load data
madeUp=read.table("data/001-madeUp.csv.gz", sep=",", header=T)
 
# load libraries
library(tidyverse)
 
# Prepare data 
theData <- madeUp %>% 
 group_by(X.Axis, Y.Axis, Group) %>% 
 dplyr::summarize(statistic=mean(randVals, na.rm = TRUE))
 
# plot
ggplot(theData, aes(X.Axis, Y.Axis)) +
	
	coord_cartesian(xlim = c(0,20), ylim = c(0,20)) +
	scale_x_continuous(breaks = seq(0,20)) +
	scale_y_continuous(breaks = seq(0,20))+
	
	geom_tile(aes(fill=statistic))+
	guides(fill=guide_legend(title='Legend'))+
	
	theme(
		panel.background = element_rect(fill= 'white', color = 'white'),
		panel.grid.major = element_line(color='#E0E0E0'),
		panel.grid.minor = element_line(color='#E0E0E0')
		)+
		
	ggtitle('Wafer Map')+
	facet_wrap(~Group)+
	scale_fill_gradientn(colors = rainbow(100))