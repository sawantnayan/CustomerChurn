import pandas as pd
import matplotlib.pyplot as plt

df=pd.read_csv("CustomerChurn.csv")

print(df.head())

print(df.isnull().sum())

churn=df.groupby("Churn").size()

churn.plot(kind="pie",autopct="%1.1f%%")

plt.title("Customer Churn Rate")

plt.show()