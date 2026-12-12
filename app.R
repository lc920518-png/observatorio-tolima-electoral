library(shiny)
library(surveydown)
library(rmarkdown)

puerto <- as.integer(Sys.getenv("SHINY_PORT", unset = "3838"))
rmarkdown::run("survey.qmd", shiny_args = list(host = "0.0.0.0", port = puerto, launch.browser = FALSE))
