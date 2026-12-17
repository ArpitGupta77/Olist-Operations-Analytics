import os
import urllib.parse
import pandas as pd
from sqlalchemy import create_engine

raw_pwd = os.getenv("MYSQL_PASSWORD", "")
PASSWORD = urllib.parse.quote_plus(raw_pwd)
ENGINE = create_engine(f"mysql+pymysql://root:{PASSWORD}@localhost:3306/olist_db")

DATA_DIR = r"D:\Portfolio\Olist-Operations-Analytics\data_raw"
FILES = [
    "olist_orders_dataset.csv",
    "olist_order_items_dataset.csv",
    "olist_order_payments_dataset.csv",
    "olist_order_reviews_dataset.csv",
    "olist_products_dataset.csv",
    "olist_customers_dataset.csv",
    "product_category_name_translation.csv",
]

for file in FILES:
    table_name = file.replace(".csv", "")
    path = os.path.join(DATA_DIR, file)
    df = pd.read_csv(path, encoding="utf-8")
    if table_name == "olist_order_reviews_dataset":
        df = df[["review_id", "order_id", "review_score", "review_creation_date"]]
    df.to_sql(table_name, con=ENGINE, if_exists="replace", index=False, chunksize=5000, method="multi")
    print(f"Loaded {table_name}: {len(df):,} rows")
