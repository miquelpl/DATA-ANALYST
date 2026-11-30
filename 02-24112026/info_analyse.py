import pandas as pd

pd.set_option("display.max_rows", None)
pd.set_option("display.max_columns", None)
pd.set_option("display.width", None)

df_peng = pd.read_csv("1_2_3_penguins.csv", sep="#")

print(df_peng)

print(df_peng.isnull().sum())