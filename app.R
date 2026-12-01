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
          p("description text"),
          h4("Context"),
          p("Data on whether peanut protein crosses into the breast milk is unclear, so we cannot confirm the presence of peanut protein in breast milk. (“LactFact”)"),
          p("https://lacted.org/podcast/lactfact-duration-of-time-that-food-proteins-are-in-breastmilk/"),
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
          p("An Increase in the diversity of foods in a baby’s diet decreases their likelihood of developing food allergy. (Lv et al.)"),
          p("https://pmc.ncbi.nlm.nih.gov/articles/PMC10912459/")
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
          p("Passive exposure to smoking, but not maternal smoking during pregnancy has an effect on the likelihood of developing a food allergy. (Kantor et al.)"),
          p("https://pmc.ncbi.nlm.nih.gov/articles/PMC5216172/")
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
          p("According to the source below, using baby formula in the first few days of life is associated with an increase in the likelihood of food allergy.
            Because baby formula uses consistent regulated food products, we want to explore if babies fed formula have a higher likelihood of developing food allergies. This is important considering exposure to more foods in linked to lesser chance of food allergy."),
          p("https://www.sciencedirect.com/science/article/pii/S2213219826007750")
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
          p("Because smoking is associated with so many negative health outcomes, we decided to explore whether parental smoking during pregnancy influences the likelihood the baby develops allergies. Studies indicate that maternal smoking of cigarettes during pregnancy does not affect the likelihood of allergies. 
            The mother smoking during pregnancy does not significantly affect the likelihood a baby will be allergic to peanuts according to the source below."),
          p("https://pmc.ncbi.nlm.nih.gov/articles/PMC5216172/ ")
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
          p("During natural birth a baby is exposed to bacteria and microbiomes that are beneficial to the development of their gut microbiome and support their immune system. Since food allergy is a disease of the immune system, we are interested in how having a C section may influence the presence of allergies. (Neu and Rushing)"),
          p("https://pmc.ncbi.nlm.nih.gov/articles/PMC3110651/")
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
          p("Food allergies have both genetic and environmental factors, so we wanted to see if patients in this group with peanut allergies align with this trend. (Committee on Food Allergies: Global Burden, Causes, Treatment, Prevention, and Public Policy et al.)
            The source below indicates that this does have an impact."),
          p("https://www.jacionline.org/article/S0091-6749(19)32606-5/pdf")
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
          p("Food allergies have both genetic and environmental factors, so we wanted to see if patients in this group with peanut allergies align with this trend. (Committee on Food Allergies: Global Burden, Causes, Treatment, Prevention, and Public Policy et al.)
            The source below indicates that this does have an impact."),
          p("https://www.jacionline.org/article/S0091-6749(19)32606-5/pdf")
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