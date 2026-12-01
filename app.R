library(shiny)
library(readr)
library(ggplot2)
library(dplyr)


source("analysis.R")

LEAPDisplay <- navbarPage(
  title = "LEAP Data Display",
  
  navbarMenu(
    title = "Effects on Relative Intensity of Peanut Allergy",
    tabPanel("Age at Cessation of Breast Feeding", value = "int.BF",
             plotOutput("bf_plot", height = "550px")
    ),
    tabPanel("Number of Foods in Diet at 3 months of Age", value = "int.num.foods",
             plotOutput("food_plot", height = "550px")
    ),
    tabPanel("Number of cigarettes smoked in the house per week", value = "int.num.cigs",
             plotOutput("cig_plot", height = "550px")
    ),
    tabPanel("Age Solids Were Introduced", value = "int.solids",
             plotOutput("solids_plot", height = "550px")
    )
  ),
  
  navbarMenu(
    title = "Factors That Affect Occurrence of Allergy",
    tabPanel("Formula Feeding", value = "occ.formula",
             plotOutput("formula_plot", height = "550px")
    ),
    tabPanel("Smoking in the House", value = "occ.smoke",
             plotOutput("smoke_plot", height = "550px")
    ),
    tabPanel("Type of Birth", value = "occ.birth",
             plotOutput("birth_plot", height = "550px")
    ),
    tabPanel("Mother's Food Allergy", value = "occ.mom",
             plotOutput("mom_plot", height = "550px")
    ),
    tabPanel("Father's Food Allergy", value = "occ.dad",
             plotOutput("dad_plot", height = "550px")
    )
  ),
  
  navbarMenu(
    title = "About The Creators or Homepage",
    tabPanel("About the Creators"),
    tabPanel("About the Data"),
    tabPanel("Acknowledgements")
  ),
  
  navbarMenu(
    title = "Citations",
    tabPanel("Citations")
  )
)

LEAPWork <- function(input, output, session) {
  # Intensity (wheal size) graphs
  output$bf_plot     <- renderPlot({ BFxP })
  output$food_plot   <- renderPlot({ FOODxP })
  output$cig_plot    <- renderPlot({ CIGxP })
  output$solids_plot <- renderPlot({ ESOLxP })
  
  # Occurrence (allergic vs. non-allergic) graphs
  output$formula_plot <- renderPlot({ FORMxAL })
  output$smoke_plot   <- renderPlot({ SMOKxAL })
  output$birth_plot   <- renderPlot({ BIRTHxAL })
  output$mom_plot     <- renderPlot({ MOMAxAL })
  output$dad_plot     <- renderPlot({ DADAxAL })
}

shinyApp(LEAPDisplay, LEAPWork)