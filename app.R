library(shiny)
LEAPDisplay <- navbarPage(
  title = "LEAP Data Display",
  
  navbarMenu(
  title = "Behavioral Effects on Relative Intensity of Peanut Allergy", 
          tabPanel("Age at Cessation of Breast Feeding", value = "int.BF"),
           tabPanel("Number of Foods in Diet at 3 months of Age", value = "int.num.foods"),
           tabPanel("Number of cigarettes smoked in the house per week", value = "int.num.cigs")),
navbarMenu(
  title = "Binary Factors That Affect Occurrence of Allergy",
  tabPanel("Type of Birth"),
  tabPanel("Smoking During Pregnancy"),
  tabPanel("Use of Baby Formula"),
  tabPanel("Mother With Food Allergy"),
  tabPanel("Father With Food Allergy")),
  navbarMenu(
  title = "About The Creators or Homepage",
  tabPanel("About the Creators"),
  tabPanel("About the Data"),
  tabPanel("Acknowledgemetns")
),
navbarMenu(
  title = "Citations",
  tabPanel("Bibliography")
))



LEAPWork <- function(input, output, session)
{
  
}
           
shinyApp(LEAPDisplay,LEAPWork)