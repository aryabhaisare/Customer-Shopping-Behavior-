import pandas as pd 
from sqlalchemy import create_engine
df =  pd.read_csv(r'F:\movies\project\customer_shopping_behavior.csv')
# print(df.head())
# print(df.info())
# print(df.describe(include='all'))
print(df.isnull().sum())
# df['Review Rating'] = df.groupby('Category')['Review Rating'].transform(lambda x: x.fillna(x.median()))
# # print(df.isnull().sum())
# df.columns = df.columns.str.lower()
# df.columns = df.columns.str.replace(" ","_")
# df = df.rename(columns={'purchase_amount_(usd)':'purchase_amount'})
# # print(df.columns)

# #create new column for age group
# labels = ["young Adult","Adult","Middle Aged","Senior"]
# df["age_group"]= pd.qcut(df["age"],q=4,labels=labels)
# # print(df[["age","age_group"]].head(10))
# #Purhase frequency days
# frequency_mapping = {
#     "Fortnightly": 14,
#     "Weekly": 7,
#     "Monthly":30,
#     "Quarterly":90,
#     "Bi-Weekly":14,
#     "Annually":365,
#     "Every 3 Months":90
# }

# df["purchase_frequency"] = df["frequency_of_purchases"].map(frequency_mapping)
# # print(df[["frequency_of_purchases","purchase_frequency"]].head(10))

# df = df.drop("promo_code_used",axis=1)

# # Step 1: Connect to PostgreSQL
# username = "postgres"
# password = "hehe"
# host = "localhost"
# port = "5432"
# database = "customer_behavior"

# engine = create_engine(
#     f"postgresql+psycopg2://{username}:{password}@{host}:{port}/{database}"
# )

# # Step 2: Load DataFrame
# #df = pd.read_csv(r'F:\movies\project\customer_shopping_behavior.csv')  # or however you create df

# table_name = "customer_behavior"

# df.to_sql(
#     table_name,
#     engine,
#     if_exists="replace",
#     index=False
# )

# print(f"Data successfully loaded into table '{table_name}' in database '{database}'.")
