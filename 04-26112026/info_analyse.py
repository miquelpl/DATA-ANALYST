import pandas as pd

pd.set_option("display.max_rows", None)
pd.set_option("display.max_columns", None)
pd.set_option("display.width", None)

df_marketing = pd.read_csv("1_4_3_marketing.csv", sep=",")

print(df_marketing.head(200))

#print(df_marketing.isnull().sum())