import pandas as pd

# read raw data
df = pd.read_excel("data/raw/soil_npk.xlsx")

# basic statistics
summary = df.describe()

# save cleaned dataset
df.to_excel("data/processed/soil_clean.xlsx", index=False)

# save summary table
summary.to_excel("tables/soil_summary_stats.xlsx")

print("Processing complete")