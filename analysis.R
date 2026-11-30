library(readr)
library(ggplot2)
library(dplyr)
SKIN <- read_csv("ADSKPT1_JACI2018.csv")
FAMHIST <- read_csv("ADFHX1_JACI2018.csv")

SKINXFAM <- left_join(SKIN, FAMHIST, by = join_by(ParticipantId)) %>% select(-("RAWWHL":"ParticipantVisit/Visit.y")) %>% select(-("STUDYID.y":"ASTREAT.y")) %>%
  select(-("DYCRYN":"DOGYN")) %>% select(-("COWYN":"MEATAGE")) %>% select(-("MOMRNCN":"DADRNCN")) %>% select(-("MATEDUC":"MATEDSP")) %>% select(-("BFAGEPR":"CURRENT")) %>%
  select(-("COMPSTC.x":"DISCSRS.x")) %>% select(-("GSTNAGE":"BCMPLYN")) %>% select(-("STUDYID.x":"TRTC.x")) %>% select(-("INFCDT.x":"SAMP.x")) %>% select(-"SEXC.x",-"FLUPTM.x",-"VISITNUM",-"ITT.x") %>%
  select(-"SEQNO", -("MOMFDLN":"SEASONB")) %>% filter(COMPST.x != 0) %>% 
  mutate(AGEYRS = (((as.numeric(difftime(FUDT.x, DAY0DT.x, units = "weeks")))/52)+ AGE.x/12)) %>% 
  mutate(
    allergy_status = factor(
      ifelse(PNTWHL > 0, "Allergic", "Non-Allergic"),
      levels = c("Non-Allergic", "Allergic")
    ),
    BIRTH = factor(BRTHTYP)
  ) %>% select(-"BRTHTYP")

View(SKINXFAM)


#Breastfeeding VS Peanut, DONE (datawise)
BFxP <- SKINXFAM %>% 
  filter(PNTWHL != 0, !is.na(BFAGEST), !is.na(PNTWHL)) %>%
  ggplot(aes(x = BFAGEST, y = PNTWHL)) +
  geom_jitter(
    width = 0.5,
    height = 0.5,
    alpha = 0.5,
    color = "#2C7FB8",
    size = 2
  ) +
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "#F28E2B",
    fill = "#FDD0A2",
    linewidth = 1.2
  ) +
  labs(
    title = "Peanut Wheal Size vs. Breastfeeding Duration",
    subtitle = "Relationship between breastfeeding cessation age and peanut wheal size",
    x = "Age Breastfeeding Stopped (Months)",
    y = "Peanut Wheal Size (mm)"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Foods VS Peanut, DONE
FOODxP <- SKINXFAM %>% 
  filter(PNTWHL != 0, !is.na(NFOODS), !is.na(PNTWHL)) %>%
  group_by(NFOODS) %>%
  mutate(label = paste0(NFOODS, "\n(n=", n(), ")")) %>%
  ggplot(aes(x = factor(NFOODS), y = PNTWHL)) +
  geom_boxplot(
    fill = "#FDD0A2",
    color = "#F28E2B",
    alpha = 0.7,
    outlier.shape = NA,
    width = 0.65
  ) +
  geom_jitter(
    width = 0.2,
    height = 0,
    size = 1.8,
    alpha = 0.5,
    color = "#2C7FB8"
  ) +
  labs(
    title = "Peanut Wheal Size vs. Number of Foods in Diet",
    subtitle = "Distribution of peanut wheal sizes across baseline diet diversity",
    x = "Number of Foods in Diet at Baseline",
    y = "Peanut Wheal Size (mm)"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Cigarettes VS Peanut, also sort of meh
CIGxP <- SKINXFAM %>% 
  filter(
    PNTWHL != 0,
    CGRTNUM != 0,
    !is.na(PNTWHL),
    !is.na(CGRTNUM)
  ) %>%
  ggplot(aes(x = CGRTNUM, y = PNTWHL)) +
  geom_count(
    color = "#2C7FB8",
    alpha = 0.7
  ) +
  scale_size_area(max_size = 6) +
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "#F28E2B",
    fill = "#FDD0A2",
    linewidth = 1.2
  ) +
  labs(
    title = "Peanut Wheal Size vs. Household Cigarette Exposure",
    subtitle = "Relationship between weekly household cigarette consumption and peanut wheal size",
    x = "Number of Cigarettes Smoked in Household per Week",
    y = "Peanut Wheal Size (mm)",
    size = "Number of Participants"
  ) +
  guides(size = "none") +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 16,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 10,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    legend.position = "right",
    legend.title = element_text(face = "bold"),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Earliest Solids VS Peanut
ESOLxP <- SKINXFAM %>%
  filter(
    PNTWHL != 0,
    !is.na(PNTWHL),
    !is.na(MINAGE)
  ) %>%
  group_by(MINAGE) %>%
  mutate(label = paste0(MINAGE, "\n(n=", n(), ")")) %>%
  ggplot(aes(x = factor(MINAGE), y = PNTWHL)) +
  geom_boxplot(
    fill = "#FDD0A2",
    color = "#F28E2B",
    alpha = 0.7,
    outlier.shape = NA,
    width = 0.65
  ) +
  geom_jitter(
    width = 0.2,
    height = 0,
    size = 1.8,
    alpha = 0.5,
    color = "#2C7FB8"
  ) +
  labs(
    title = "Peanut Wheal Size vs. Age Solids Were Introduced",
    subtitle = "Distribution of peanut wheal sizes by minimum age of solid food introduction",
    x = "Minimum Age Solids Introduced (Months)",
    y = "Peanut Wheal Size (mm)"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Birth Type vs Allergic Percent
BIRTHxAL <- SKINXFAM %>%
  filter(!is.na(BIRTH), !is.na(allergy_status)) %>%
  ggplot(aes(x = BIRTH, fill = allergy_status)) +
  geom_bar(position = "fill", width = 0.65, color = "white") +
  scale_y_continuous(
    labels = scales::percent,
    breaks = seq(0, 1, 0.2),
    expand = c(0, 0)
  ) +
  scale_fill_manual(
    values = c("#2C7FB8", "#F28E2B"),
    name = "Peanut Allergy Status"
  ) +
  labs(
    x = "Type of Birth",
    y = "Percentage of Participants",
    title = "Peanut Allergy by Type of Birth",
    subtitle = "Distribution of peanut allergy status by type of birth"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    legend.position = "bottom",
    legend.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Smokers in House vs Allergic Percent
SMOKxAL <- SKINXFAM %>%
  filter(!is.na(SMKHSYN), !is.na(allergy_status)) %>%
  ggplot(aes(x = SMKHSYN, fill = allergy_status)) +
  geom_bar(position = "fill", width = 0.65, color = "white") +
  scale_y_continuous(
    labels = scales::percent,
    breaks = seq(0, 1, 0.2),
    expand = c(0, 0)
  ) +
  scale_fill_manual(
    values = c("#2C7FB8", "#F28E2B"),
    name = "Peanut Allergy Status"
  ) +
  labs(
    x = "Did anyone smoke in the house?",
    y = "Percentage of Participants",
    title = "Peanut Allergy by Smoking in Household",
    subtitle = "Distribution of peanut allergy status by presence of smoking in household"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    legend.position = "bottom",
    legend.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Father Food Allergy vs Allergic Percent
DADAxAL <- SKINXFAM %>%
  filter(!is.na(DADFD), !is.na(allergy_status)) %>%
  ggplot(aes(x = DADFD, fill = allergy_status)) +
  geom_bar(position = "fill", width = 0.65, color = "white") +
  scale_y_continuous(
    labels = scales::percent,
    breaks = seq(0, 1, 0.2),
    expand = c(0, 0)
  ) +
  scale_fill_manual(
    values = c("#2C7FB8", "#F28E2B"),
    name = "Peanut Allergy Status"
  ) +
  labs(
    x = "Did the Father Have a Food Allergy?",
    y = "Percentage of Participants",
    title = "Peanut Allergy by Food Allergy in Father",
    subtitle = "Distribution of peanut allergy status by food allergy in father"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    legend.position = "bottom",
    legend.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Mother Food Allergy vs Allergic Percent
MOMAxAL <- SKINXFAM %>%
  filter(!is.na(MOMFD), !is.na(allergy_status)) %>%
  ggplot(aes(x = MOMFD, fill = allergy_status)) +
  geom_bar(position = "fill", width = 0.65, color = "white") +
  scale_y_continuous(
    labels = scales::percent,
    breaks = seq(0, 1, 0.2),
    expand = c(0, 0)
  ) +
  scale_fill_manual(
    values = c("#2C7FB8", "#F28E2B"),
    name = "Peanut Allergy Status"
  ) +
  labs(
    x = "Did the Mother Have a Food Allergy?",
    y = "Percentage of Participants",
    title = "Peanut Allergy by Food Allergy in Mother",
    subtitle = "Distribution of peanut allergy status by food allergy in mother"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    legend.position = "bottom",
    legend.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

#Formula Given vs Allergic Percent
FORMxAL <- SKINXFAM %>%
  filter(!is.na(FRMULA), !is.na(allergy_status)) %>%
  ggplot(aes(x = FRMULA, fill = allergy_status)) +
  geom_bar(position = "fill", width = 0.65, color = "white") +
  scale_y_continuous(
    labels = scales::percent,
    breaks = seq(0, 1, 0.2),
    expand = c(0, 0)
  ) +
  scale_fill_manual(
    values = c("#2C7FB8", "#F28E2B"),
    name = "Peanut Allergy Status"
  ) +
  labs(
    x = "Was the Baby Given Formula?",
    y = "Percentage of Participants",
    title = "Peanut Allergy by Formula Feeding",
    subtitle = "Distribution of peanut allergy status by formula exposure"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 17,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5,
      color = "gray40"
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(color = "gray20"),
    legend.position = "bottom",
    legend.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )
