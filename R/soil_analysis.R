library(tidyverse)
library (readxl)

# read processed data
soil <- read_excel("data/processed/soil_clean.xlsx")

# view summary
summary(soil)

# correlation matrix
cor_matrix <- cor(soil[,3:6])

# save table
write.csv(cor_matrix, "tables/correlation_matrix.csv")

print("R analysis complete")
