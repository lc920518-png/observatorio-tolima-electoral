library(shiny)
library(surveydown)
library(rmarkdown)

rmarkdown::run("survey.qmd", shiny_args = list(launch.browser = FALSE))
