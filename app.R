library(shiny)
library(readr)
library(ggplot2)
library(dplyr)


source("analysis.R")

LEAPDisplay <- navbarPage(
  title = "LEAP Data Display",
  
  tabPanel(
    title = "Homepage",
  ),
  
  navbarMenu(
    title = "Effects on Relative Intensity of Peanut Allergy",
    tabPanel(
      "Age at Cessation of Breast Feeding",
      value = "int.BF",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("bf_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Describe how relative peanut allergy intensity (wheal size) is plotted against age at cessation of breastfeeding, noting sample size and key trends across groups."),
          h4("Context"),
          p("Add background context on how breastfeeding duration and timing of weaning relate to infant immune tolerance and food sensitization in the LEAP cohort.")
        )
      )
    ),
    tabPanel(
      "Number of Foods in Diet at 3 months of Age",
      value = "int.num.foods",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("food_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Describe how relative peanut allergy intensity varies across the number of foods introduced into the infant diet by 3 months of age."),
          h4("Context"),
          p("Add background context on early dietary diversity and oral tolerance development during infancy.")
        )
      )
    ),
    tabPanel(
      "Number of cigarettes smoked in the house per week",
      value = "int.num.cigs",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("cig_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Describe how relative peanut allergy intensity compares across weekly household cigarette counts."),
          h4("Context"),
          p("Add background context on indoor tobacco smoke exposure, airway/mucosal irritation, and allergic response intensity.")
        )
      )
    ),
    tabPanel(
      "Age Solids Were Introduced",
      value = "int.solids",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("solids_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Describe how relative peanut allergy intensity relates to the age at which solid foods were first introduced."),
          h4("Context"),
          p("Add background context on complementary feeding timing and early allergen introduction in high-risk infants from the LEAP study.")
        )
      )
    )
  ),
  
  navbarMenu(
    title = "Factors That Affect Occurrence of Allergy",
    tabPanel(
      "Formula Feeding",
      value = "occ.formula",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("formula_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Add a brief explanation of what this chart displays, including the variables on each axis, sample size, and key patterns in peanut allergy occurrence across formula feeding groups."),
          h4("Context"),
          p("Add clinical or background context explaining why early formula feeding was examined in the LEAP cohort and how these results relate to early allergen exposure.")
        )
      )
    ),
    tabPanel(
      "Smoking in the House",
      value = "occ.smoke",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("smoke_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Add a brief explanation of what this chart displays, including the variables on each axis, sample size, and key patterns in peanut allergy occurrence by household smoking status."),
          h4("Context"),
          p("Add background context on secondhand smoke exposure as an environmental factor in infant immune development and sensitization risk.")
        )
      )
    ),
    tabPanel(
      "Type of Birth",
      value = "occ.birth",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("birth_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Add a brief explanation of what this chart displays, including the variables on each axis, sample size, and key patterns across delivery methods."),
          h4("Context"),
          p("Add background context on how mode of delivery (vaginal vs. cesarean) influences early infant microbiome colonization and potential allergy risk.")
        )
      )
    ),
    tabPanel(
      "Mother's Food Allergy",
      value = "occ.mom",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("mom_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Add a brief explanation of what this chart displays, including the variables on each axis, sample size, and key patterns based on maternal food allergy history."),
          h4("Context"),
          p("Add background context on hereditary and maternal factors in atopic risk and how parental food allergies were recorded in the LEAP dataset.")
        )
      )
    ),
    tabPanel(
      "Father's Food Allergy",
      value = "occ.dad",
      fluidPage(
        div(
          style = "max-width: 960px; margin: 0 auto 30px auto;",
          plotOutput("dad_plot", height = "550px"),
          br(),
          h4("Description"),
          p("Add a brief explanation of what this chart displays, including the variables on each axis, sample size, and key patterns based on paternal food allergy history."),
          h4("Context"),
          p("Add background context comparing paternal genetic contribution to atopy with maternal history in high-risk infants.")
        )
      )
    )
  ),
  
  tabPanel(
    title = "Impacts",
  ),
  
  navbarMenu(
    title = "About The Project",
    tabPanel("About the Creators",
             fluidPage(
               h2("Meet the Team", style = "text-align: center;"),
               p("Lance and Mason come from different backgrounds scientifically but have collaborated to better understand allergies in infants.", style = "text-align: center;"),
               br(),
               fluidRow(
                 column(
                   width = 6,
                   div(
                     style = "text-align: center; max-width: 340px; margin: 0 auto 30px auto;",
                     class = "creator-card",
                     tags$img(src = "lh.jpeg", alt = "Creator 1", style = "width: 200px; height: 200px; object-fit: cover; object-position: center top; border-radius: 8px; margin-bottom: 14px;"),
                     h4("Lance Hebert"),
                     p("Lance Hebert (Class of 2027) is a Neuroscience major attending medical school in the fall of 2027. He entered this class with minimal coding experience but spent this past summer shadowing in a private practice allergy clinic. Lance works part time as a research associate for a non-profit focused on Allergy and Cardiac Arrest knowledge and preparation. ")
                   )
                 ),
                 column(
                   width = 6,
                   div(
                     style = "text-align: center; max-width: 340px; margin: 0 auto 30px auto;",
                     class = "creator-card",
                     tags$img(src = "ms.jpeg", alt = "Creator 2", style = "width: 200px; height: 200px; object-fit: cover; object-position: center top; border-radius: 8px; margin-bottom: 14px;"),
                     h4("Mason Stanley"),
                     p("Mason Stanley (Class of 2028) is a Geology major with a Data Science Minor. He has skills in Python, R and geospatial workspaces. Mason is focused on the broader energy sector transition and market dynamics. He is pursuing opportunities in energy-sector research, analysis, and technical consulting.")
                   )
                 )
               )
             )
    ),
    tabPanel("About the Data",fluidPage(
      div(
        style = "max-width: 800px; margin: 0 auto 40px auto;",
        h2("About the Data"),
        p("The data used in this study came from the LEAP study between 2006 and 2009. This study enrolled patients ages 4-11 months old. All participants were known to be at a high risk of allergy or known to be allergic to eggs."),
        
        h4("Subsets Used"),
        p("We joined behavioral and family demographics of each patient with their results in the peanut allergy tests."),
        
        h4("Data Cleaning and Organization"),
        p("Each graph we created used different columns of data. In many columns, missing data was its own indicator (ex. for which food allergies a parent had, N/A means none). For this reason, we had to remove different patients with missing data on a graph-by-graph basis to maximize the number of observations in each analysis."),
        p("All data was collected from a single site at King's College Hospital in London, England."),
        br(),
        tags$img(
          src = "locmap.png", 
          alt = "Location map displaying King's College Hospital with reference to the greater United Kingdom.",
          style = "width: 100%; max-width: 750px; height: auto; display: block; margin: 20px auto; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1);"
        ),
        p(
          "Figure 1: Location map displaying King's College Hospital with reference to the greater United Kingdom.",
          style = "text-align: center; color: #666; font-size: 0.9em;"
        )
      )
    )
    ),
    tabPanel(
      "Acknowledgements",
      fluidPage(
        div(
          style = "max-width: 800px; margin: 0 auto 40px auto;",
          h2("Acknowledgements"),
          p("The creators are students of Washington and Lee University and used the facilities of the school to create this website. Professor Zannatul Ferdous developed the goal for this project and helped the creators with questions they ran into along the way. This research received no other funding.")
        )
      )
    )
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