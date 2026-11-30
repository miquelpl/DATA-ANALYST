import pandas as pd
import seaborn as sns

pd.set_option("display.max_rows", None)
pd.set_option("display.max_columns", None)
pd.set_option("display.width", None)

df = sns.load_dataset("taxis")
df.describe()
