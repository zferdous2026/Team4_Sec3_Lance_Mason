library(shiny)
library(bslib)
library(readr)
library(ggplot2)
library(dplyr)

source("analysis.R")

# Shared session visit counter
visit_counter <- reactiveVal(0)

# Custom Bootstrap 5 theme using your chart palette
leap_theme <- bs_theme(
  version = 5,
  bg = "#F4F7FA",
  fg = "#1E293B",
  primary = "#2C7FB8",
  secondary = "#F28E2B",
  base_font = font_google("Inter"),
  heading_font = font_google("Plus Jakarta Sans"),
  "navbar-bg" = "#2C7FB8"
)

# Reusable layout for all 9 plot pages
plot_page_layout <- function(title_text, plot_id, description_text, context_text, source_url = NULL) {
  div(
    class = "page-wrapper",
    div(
      class = "page-header-bar",
      h2(title_text, class = "page-title")
    ),
    layout_columns(
      col_widths = c(8, 4),
      gap = "20px",
      
      # Left: Expandable Chart Card
      card(
        full_screen = TRUE,
        class = "modern-card plot-card",
        card_header(
          class = "d-flex justify-content-between align-items-center bg-white border-bottom",
          span(strong("Data Visualization"), style = "color: #2C7FB8;"),
          span("Hover & click bottom-right to expand", class = "text-muted", style = "font-size: 0.8em;")
        ),
        card_body(
          plotOutput(plot_id, height = "520px")
        )
      ),
      
      # Right: Stacked Description & Context Cards
      div(
        class = "d-flex flex-column gap-3",
        card(
          class = "modern-card accent-blue",
          card_body(
            h5("Description", class = "card-section-title text-primary-custom"),
            p(description_text, class = "mb-0")
          )
        ),
        card(
          class = "modern-card accent-orange",
          card_body(
            h5("Context", class = "card-section-title text-accent-custom"),
            p(context_text),
            if (!is.null(source_url)) {
              tags$a(
                href = source_url,
                target = "_blank",
                class = "btn btn-outline-secondary btn-sm source-btn mt-1",
                "View Source ↗"
              )
            }
          )
        )
      )
    )
  )
}

LEAPDisplay <- page_navbar(
  id = "main_nav",
  title = span(strong("LEAP"), " Data Display"),
  theme = leap_theme,
  bg = "#2C7FB8",
  inverse = TRUE,
  
  header = tags$head(
    tags$style(HTML("
      /* Global & Container Styling */
      body { background-color: #F4F7FA; }
      .navbar { box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
      .navbar-brand { font-weight: 700; letter-spacing: 0.3px; }
      .page-wrapper { max-width: 1240px; margin: 16px auto 40px auto; padding: 0 12px; }
      .narrow-wrapper { max-width: 880px; margin: 20px auto 40px auto; padding: 0 12px; }
      .page-title { font-weight: 700; color: #1E293B; margin-bottom: 18px; font-size: 1.65rem; }

      /* Cards & Accents */
      .modern-card {
        background: #FFFFFF;
        border: 1px solid #E2E8F0;
        border-radius: 12px;
        box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
        transition: transform 0.2s ease, box-shadow 0.2s ease;
      }
      .hover-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 24px rgba(15, 23, 42, 0.09);
      }
      .accent-blue { border-left: 5px solid #2C7FB8 !important; }
      .accent-orange { border-left: 5px solid #F28E2B !important; }
      .top-accent-blue { border-top: 4px solid #2C7FB8 !important; }
      .top-accent-orange { border-top: 4px solid #F28E2B !important; }

      .text-primary-custom { color: #2C7FB8; font-weight: 700; }
      .text-accent-custom { color: #D97706; font-weight: 700; }
      .card-section-title { margin-bottom: 10px; font-size: 1.05rem; }

      /* Hero & KPI Cards */
      .visit-pill {
        display: inline-block;
        background: #FFF7ED;
        color: #C2410C;
        border: 1px solid #FDBA74;
        padding: 5px 14px;
        border-radius: 999px;
        font-size: 0.85rem;
        font-weight: 600;
      }
      .hero-card {
        padding: 36px 32px;
        text-align: center;
      }
      .kpi-value { font-size: 1.5rem; font-weight: 700; color: #1E293B; margin-bottom: 2px; }
      .kpi-label { font-size: 0.85rem; color: #64748B; text-transform: uppercase; letter-spacing: 0.5px; }

      /* Buttons */
      .btn-leap-blue {
        background-color: #2C7FB8; color: #FFF; border: none;
        padding: 10px 22px; border-radius: 8px; font-weight: 600;
      }
      .btn-leap-blue:hover { background-color: #236694; color: #FFF; }
      .btn-leap-orange {
        background-color: #F28E2B; color: #FFF; border: none;
        padding: 10px 22px; border-radius: 8px; font-weight: 600;
      }
      .btn-leap-orange:hover { background-color: #D97706; color: #FFF; }
      .source-btn { border-color: #F28E2B; color: #C2410C; font-weight: 600; border-radius: 6px; }
      .source-btn:hover { background-color: #F28E2B; color: #FFF; border-color: #F28E2B; }

      /* Citations */
      .citation {
        padding-left: 36px;
        text-indent: -36px;
        line-height: 1.8;
        margin-bottom: 14px;
      }
    "))
  ),
  
  # ================= HOME =================
  nav_panel(
    title = "Home",
    value = "home",
    div(
      class = "narrow-wrapper",
      div(
        class = "d-flex justify-content-end mb-3",
        span(class = "visit-pill", "Page Visits: ", textOutput("visit_count", inline = TRUE))
      ),
      
      card(
        class = "modern-card hero-card mb-4",
        tags$img(
          src = "Picture1.jpg",
          alt = "LEAP Data Exploration Console",
          style = "width: 100%; max-width: 320px; height: auto; display: block; margin: 0 auto 24px auto; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.08);"
        ),
        h1("Welcome to the LEAP Data Exploration Console", style = "font-weight: 700; font-size: 2rem; margin-bottom: 16px; color: #1E293B;"),
        p("This website allows you to look at whether different biological and environmental changes are correlated with an increase in peanut allergy occurrence and peanut allergy intensity. Peanut allergy intensity is indicated by “Peanut Wheal Size”."),
        p("Our study considers data from the LEAP (Learning Early About Peanut Allergy) study published in 2015 by the New England Journal of Medicine."),
        p("Click on the tabs above or use the quick links below to explore the data, learn more about the LEAP study, or meet the authors of this website.", class = "text-muted"),
        div(
          class = "d-flex justify-content-center gap-3 mt-4 flex-wrap",
          actionButton("go_intensity", "Explore Allergy Intensity", class = "btn-leap-blue"),
          actionButton("go_occurrence", "Explore Allergy Occurrence", class = "btn-leap-orange")
        )
      ),
      
      # Study Highlights KPI Row
      layout_columns(
        col_widths = c(4, 4, 4),
        gap = "16px",
        card(
          class = "modern-card top-accent-blue text-center p-3",
          div(class = "kpi-value", "2006 – 2009"),
          div(class = "kpi-label", "LEAP Study Window")
        ),
        card(
          class = "modern-card top-accent-orange text-center p-3",
          div(class = "kpi-value", "4 – 11 Months"),
          div(class = "kpi-label", "High-Risk Infant Cohort")
        ),
        card(
          class = "modern-card top-accent-blue text-center p-3",
          div(class = "kpi-value", "London, UK"),
          div(class = "kpi-label", "King's College Hospital")
        )
      )
    )
  ),
  
  # ================= INTENSITY =================
  nav_menu(
    title = "Allergy Intensity",
    nav_panel(
      "Age at Cessation of Breast Feeding",
      value = "int.BF",
      plot_page_layout(
        title_text = "Age at Cessation of Breast Feeding",
        plot_id = "bf_plot",
        description_text = "The age that breast feeding was stopped is slightly negatively correlated with the size of the subject’s peanut wheal.",
        context_text = "Data on whether peanut protein crosses into the breast milk is unclear, so we cannot confirm the presence of peanut protein in breast milk. (“LactFact”)",
        source_url = "https://lacted.org/podcast/lactfact-duration-of-time-that-food-proteins-are-in-breastmilk/"
      )
    ),
    nav_panel(
      "Number of Foods in Diet at 3 Months",
      value = "int.num.foods",
      plot_page_layout(
        title_text = "Number of Foods in Diet at 3 Months of Age",
        plot_id = "food_plot",
        description_text = "Our data does not indicate an association between the number of foods in a subject’s diet at baseline and the Peanut Wheal size. We would expect patients who have not been exposed to as many foods to be more likely to have a peanut allergy, but that is not supported here. The large peanut wheal for patients with 1 food in their diet does not have enough power to show correlation because there were only 4 patients in this group.",
        context_text = "An increase in the diversity of foods in a baby’s diet decreases their likelihood of developing food allergy. (Lv et al.)",
        source_url = "https://pmc.ncbi.nlm.nih.gov/articles/PMC10912459/"
      )
    ),
    nav_panel(
      "Cigarettes Smoked in House / Week",
      value = "int.num.cigs",
      plot_page_layout(
        title_text = "Number of Cigarettes Smoked in the House per Week",
        plot_id = "cig_plot",
        description_text = "A negative correlation is associated between the number of cigarettes smoked in the house and the size of the peanut wheal. This goes against what we predicted based on the research below.",
        context_text = "Passive exposure to smoking, but not maternal smoking during pregnancy, has an effect on the likelihood of developing a food allergy. (Kantor et al.)",
        source_url = "https://pmc.ncbi.nlm.nih.gov/articles/PMC5216172/"
      )
    ),
    nav_panel(
      "Age Solids Were Introduced",
      value = "int.solids",
      plot_page_layout(
        title_text = "Age Solids Were Introduced",
        plot_id = "solids_plot",
        description_text = "There is no trend between the age solids were introduced to subjects and the size of their peanut wheal.",
        context_text = "Exposure to food proteins at a young age decreases the likelihood that an individual will become allergic to them. This makes the age a diet of solids was introduced relevant as an indication of potential diet diversity. (Fleischer et al.)"
      )
    )
  ),
  
  # ================= OCCURRENCE =================
  nav_menu(
    title = "Allergy Occurrence",
    nav_panel(
      "Formula Feeding",
      value = "occ.formula",
      plot_page_layout(
        title_text = "Formula Feeding",
        plot_id = "formula_plot",
        description_text = "Our study does not indicate a significant correlation between babies consuming formula and food allergy. Research on the impact of formula on food allergy indicates only specific situations in which the occurrence of allergy is affected by the use of formula.",
        context_text = "According to the source below, using baby formula in the first few days of life is associated with an increase in the likelihood of food allergy. Because baby formula uses consistent regulated food products, we want to explore if babies fed formula have a higher likelihood of developing food allergies. This is important considering exposure to more foods is linked to a lesser chance of food allergy.",
        source_url = "https://www.sciencedirect.com/science/article/pii/S2213219826007750"
      )
    ),
    nav_panel(
      "Smoking in the House",
      value = "occ.smoke",
      plot_page_layout(
        title_text = "Smoking in the House",
        plot_id = "smoke_plot",
        description_text = "Smoking in the house is significantly correlated with an increased likelihood of peanut allergy. This is in line with what we expected to see based on the research below.",
        context_text = "Because smoking is associated with so many negative health outcomes, we decided to explore whether parental smoking during pregnancy influences the likelihood the baby develops allergies. Studies indicate that maternal smoking of cigarettes during pregnancy does not significantly affect the likelihood a baby will be allergic to peanuts according to the source below.",
        source_url = "https://pmc.ncbi.nlm.nih.gov/articles/PMC5216172/"
      )
    ),
    nav_panel(
      "Type of Birth",
      value = "occ.birth",
      plot_page_layout(
        title_text = "Type of Birth",
        plot_id = "birth_plot",
        description_text = "There is an insignificant increase in the likelihood of having a food allergy when babies are born via C-section. The direction of this trend is in line with what we expect, but more data would need to be collected to confirm the significance of this trend in our study.",
        context_text = "During natural birth a baby is exposed to bacteria and microbiomes that are beneficial to the development of their gut microbiome and support their immune system. Since food allergy is a disease of the immune system, we are interested in how having a C-section may influence the presence of allergies. (Neu and Rushing)",
        source_url = "https://pmc.ncbi.nlm.nih.gov/articles/PMC3110651/"
      )
    ),
    nav_panel(
      "Mother's Food Allergy",
      value = "occ.mom",
      plot_page_layout(
        title_text = "Mother's Food Allergy",
        plot_id = "mom_plot",
        description_text = "Having a mother with a food allergy is significantly correlated with an increased likelihood of peanut allergy. This is in line with what we expected to see based on other research linking allergies to genetic factors.",
        context_text = "Food allergies have both genetic and environmental factors, so we wanted to see if patients in this group with peanut allergies align with this trend. (Committee on Food Allergies et al.) The source below indicates that this does have an impact.",
        source_url = "https://www.jacionline.org/article/S0091-6749(19)32606-5/pdf"
      )
    ),
    nav_panel(
      "Father's Food Allergy",
      value = "occ.dad",
      plot_page_layout(
        title_text = "Father's Food Allergy",
        plot_id = "dad_plot",
        description_text = "Having a father with a food allergy is significantly correlated with an increased likelihood of peanut allergy. This is in line with what we expected to see based on other research linking allergies to genetic factors.",
        context_text = "Food allergies have both genetic and environmental factors, so we wanted to see if patients in this group with peanut allergies align with this trend. (Committee on Food Allergies et al.) The source below indicates that this does have an impact.",
        source_url = "https://www.jacionline.org/article/S0091-6749(19)32606-5/pdf"
      )
    )
  ),
  
  # ================= IMPACTS =================
  nav_panel(
    title = "Impacts",
    div(
      class = "narrow-wrapper",
      h2("Impacts & Considerations", class = "page-title"),
      layout_columns(
        col_widths = c(6, 6),
        gap = "20px",
        card(
          class = "modern-card accent-blue p-3",
          card_body(
            h4("Discussion", class = "text-primary-custom mb-3"),
            p("The information presented on this website is to help parents identify what behavioral and genetic changes are correlated with an increased chance of food allergy in their children.")
          )
        ),
        card(
          class = "modern-card accent-orange p-3",
          card_body(
            h4("Limitations", class = "text-accent-custom mb-3"),
            p("It is important to note that this data is correlational and from a single study at one hospital. Larger and more diverse population groups should be explored to confirm our findings. Additionally, all participants were at high risk of allergy.")
          )
        )
      )
    )
  ),
  
  # ================= ABOUT THE PROJECT =================
  nav_menu(
    title = "About",
    nav_panel(
      "About the Creators",
      div(
        class = "narrow-wrapper",
        div(
          class = "text-center mb-4",
          h2("Meet the Team", class = "page-title mb-2"),
          p("Lance and Mason come from different backgrounds scientifically but have collaborated to better understand allergies in infants.", class = "text-muted")
        ),
        layout_columns(
          col_widths = c(6, 6),
          gap = "24px",
          card(
            class = "modern-card hover-card top-accent-blue text-center p-4",
            tags$img(
              src = "lh.jpeg", alt = "Lance Hebert",
              style = "width: 180px; height: 180px; object-fit: cover; object-position: center top; border-radius: 50%; margin: 0 auto 16px auto; border: 4px solid #E2E8F0;"
            ),
            h4("Lance Hebert", style = "font-weight: 700; margin-bottom: 4px;"),
            p("Class of 2027 • Neuroscience", class = "text-primary-custom mb-3", style = "font-size: 0.9rem;"),
            p("Lance Hebert (Class of 2027) is a Neuroscience major attending medical school in the fall of 2027. He entered this class with minimal coding experience but spent this past summer shadowing in a private practice allergy clinic. Lance works part time as a research associate for a non-profit focused on Allergy and Cardiac Arrest knowledge and preparation.")
          ),
          card(
            class = "modern-card hover-card top-accent-orange text-center p-4",
            tags$img(
              src = "ms.jpeg", alt = "Mason Stanley",
              style = "width: 180px; height: 180px; object-fit: cover; object-position: center top; border-radius: 50%; margin: 0 auto 16px auto; border: 4px solid #E2E8F0;"
            ),
            h4("Mason Stanley", style = "font-weight: 700; margin-bottom: 4px;"),
            p("Class of 2028 • Geology & Data Science", class = "text-accent-custom mb-3", style = "font-size: 0.9rem;"),
            p("Mason Stanley (Class of 2028) is a Geology major with a Data Science Minor. He has skills in Python, R and geospatial workspaces. Mason is focused on the broader energy sector transition and market dynamics. He is pursuing opportunities in energy-sector research, analysis, and technical consulting.")
          )
        )
      )
    ),
    
    nav_panel(
      "About the Data",
      div(
        class = "narrow-wrapper",
        card(
          class = "modern-card p-4",
          h2("About the Data", class = "page-title"),
          p("The data used in this study came from the LEAP study between 2006 and 2009. This study enrolled patients ages 4-11 months old. All participants were known to be at a high risk of allergy or known to be allergic to eggs."),
          
          h5("Subsets Used", class = "text-primary-custom mt-4"),
          p("We joined behavioral and family demographics of each patient with their results in the peanut allergy tests."),
          
          h5("Data Cleaning and Organization", class = "text-primary-custom mt-4"),
          p("Each graph we created used different columns of data. In many columns, missing data was its own indicator (ex. for which food allergies a parent had, N/A means none). For this reason, we had to remove different patients with missing data on a graph-by-graph basis to maximize the number of observations in each analysis."),
          p("All data was collected from a single site at King's College Hospital in London, England."),
          
          tags$img(
            src = "locmap.png",
            alt = "Location map displaying King's College Hospital with reference to the greater United Kingdom.",
            style = "width: 100%; max-width: 720px; height: auto; display: block; margin: 24px auto 10px auto; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.08);"
          ),
          p("Figure 1: Location map displaying King's College Hospital with reference to the greater United Kingdom.",
            style = "text-align: center; color: #64748B; font-size: 0.9em; margin-bottom: 24px;"),
          
          h5("Dataset Links", class = "text-accent-custom mt-3"),
          p("The two datasets used are linked below and can be accessed on TrialShare with an account and upon agreeance to the terms of service."),
          div(
            class = "d-flex gap-3 flex-wrap mt-2",
            tags$a(
              href = "https://www.itntrialshare.org/study/Studies/ITN019ADPUBLIC/Study%20Data/dataset.view?datasetId=7",
              target = "_blank", class = "btn btn-leap-blue btn-sm", "Skin Test Dataset ↗"
            ),
            tags$a(
              href = "https://www.itntrialshare.org/study/Studies/ITN019ADPUBLIC/Study%20Data/dataset.view?datasetId=1",
              target = "_blank", class = "btn btn-leap-orange btn-sm", "Demographics Dataset ↗"
            )
          )
        )
      )
    ),
    
    nav_panel(
      "Acknowledgements",
      div(
        class = "narrow-wrapper",
        card(
          class = "modern-card accent-blue p-4",
          h2("Acknowledgements", class = "page-title"),
          p("The creators are students of Washington and Lee University and used the facilities of the school to create this website. Professor Zannatul Ferdous developed the goal for this project and helped the creators with questions they ran into along the way. This research received no other funding.", class = "mb-0")
        )
      )
    )
  ),
  
  # ================= CITATIONS =================
  nav_panel(
    title = "Citations",
    div(
      class = "narrow-wrapper",
      card(
        class = "modern-card p-4",
        h3("Works Cited", style = "text-align: center; font-weight: 700; margin-bottom: 24px; color: #1E293B;"),
        
        p(class = "citation", "Committee on Food Allergies: Global Burden, Causes, Treatment, Prevention, and Public Policy, et al. ", em("Finding a Path to Safety in Food Allergy: Assessment of the Global Burden, Causes, Prevention, Management, and Public Policy"), ". Edited by Virginia A. Stallings and Maria P. Oria, National Academies Press, 2017. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.17226/23658", "https://doi.org/10.17226/23658", target = "_blank"), "."),
        p(class = "citation", "Fleischer, David M., et al. “Primary Prevention of Allergic Disease Through Nutritional Interventions.” ", em("The Journal of Allergy and Clinical Immunology: In Practice"), ", vol. 1, no. 1, Jan. 2013, pp. 29–36. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.1016/j.jaip.2012.09.003", "https://doi.org/10.1016/j.jaip.2012.09.003", target = "_blank"), "."),
        p(class = "citation", "Hoel, Sveinung T., et al. “Birth Mode Is Associated with Development of Atopic Dermatitis in Infancy and Early Childhood.” ", em("Journal of Allergy and Clinical Immunology: Global"), ", vol. 2, no. 3, Aug. 2023, p. 100104. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.1016/j.jacig.2023.100104", "https://doi.org/10.1016/j.jacig.2023.100104", target = "_blank"), "."),
        p(class = "citation", "Kantor, Robert, et al. “Association of Atopic Dermatitis with Smoking: A Systematic Review and Meta-Analysis.” ", em("Journal of the American Academy of Dermatology"), ", vol. 75, no. 6, Dec. 2016, pp. 1119-1125.e1. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.1016/j.jaad.2016.07.017", "https://doi.org/10.1016/j.jaad.2016.07.017", target = "_blank"), "."),
        p(class = "citation", "“LactFact: Duration of Time That Food Proteins Are in Breastmilk.” ", em("IABLE"), ", ", tags$a(href = "https://lacted.org/podcast/lactfact-duration-of-time-that-food-proteins-are-in-breastmilk/", "https://lacted.org/podcast/lactfact-duration-of-time-that-food-proteins-are-in-breastmilk/", target = "_blank"), ". Accessed 30 Nov. 2026."),
        p(class = "citation", "Lv, YuXin, et al. “Associations between Diet Diversity during Infancy and Atopic Disease in Later Life: Systematic Review.” ", em("Journal of Allergy and Clinical Immunology: Global"), ", vol. 3, no. 2, May 2024, p. 100221. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.1016/j.jacig.2024.100221", "https://doi.org/10.1016/j.jacig.2024.100221", target = "_blank"), "."),
        p(class = "citation", "Neu, Josef, and Jona Rushing. “Cesarean Versus Vaginal Delivery: Long-Term Infant Outcomes and the Hygiene Hypothesis.” ", em("Clinics in Perinatology"), ", vol. 38, no. 2, June 2011, pp. 321–31. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.1016/j.clp.2011.03.008", "https://doi.org/10.1016/j.clp.2011.03.008", target = "_blank"), "."),
        p(class = "citation", "Nilsson, Jennie K., et al. “Infant Formula Introduced Within 24 Hours of Birth Increases Egg Allergy Risk.” ", em("The Journal of Allergy and Clinical Immunology: In Practice"), ", vol. 14, no. 11, Nov. 2026, pp. 2678–85. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.1016/j.jaip.2026.08.040", "https://doi.org/10.1016/j.jaip.2026.08.040", target = "_blank"), "."),
        p(class = "citation", "Ravn, Nina H., et al. “How Does Parental History of Atopic Disease Predict the Risk of Atopic Dermatitis in a Child? A Systematic Review and Meta-Analysis.” ", em("Journal of Allergy and Clinical Immunology"), ", vol. 145, no. 4, Apr. 2020, pp. 1182–93. ", em("DOI.org"), ", ", tags$a(href = "https://doi.org/10.1016/j.jaci.2019.12.899", "https://doi.org/10.1016/j.jaci.2019.12.899", target = "_blank"), ".")
      )
    )
  )
)

LEAPWork <- function(input, output, session) {
  # Increment visit counter per session
  isolate({
    visit_counter(visit_counter() + 1)
  })
  output$visit_count <- renderText({
    visit_counter()
  })
  
  # Home page quick-navigation buttons
  observeEvent(input$go_intensity, {
    nav_select("main_nav", selected = "int.BF")
  })
  observeEvent(input$go_occurrence, {
    nav_select("main_nav", selected = "occ.formula")
  })
  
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