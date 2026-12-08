library(shiny)
library(surveydown)
library(quarto)
library(rmarkdown)

if (!dir.exists("_survey")) dir.create("_survey", recursive = TRUE)
if (!file.exists("_survey/survey.html")) {
  quarto::quarto_render("survey.qmd")
  if (file.exists("survey.html")) file.copy("survey.html", "_survey/survey.html", overwrite = TRUE)
}

rmarkdown::run("survey.qmd", shiny_args = list(launch.browser = FALSE))
