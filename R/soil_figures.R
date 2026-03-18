library(tidyverse)

soil <- read_excel("data/processed/soil_clean.xlsx")

p <- ggplot(soil, aes(x = N_mgkg, y = organic_carbon)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  theme_minimal() +
  labs(
    title = "Relationship between Soil Nitrogen and Organic Carbon",
    x = "Nitrogen (mg/kg)",
    y = "Organic Carbon (%)"
  )

print(p)
ggsave("figures/nitrogen_oc_relationship.png", p, width = 6, height = 4)

print("Figure created")
