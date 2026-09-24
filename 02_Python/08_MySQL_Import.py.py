import pandas as pd
import mysql.connector

file = r"C:\Users\Admin\Documents\Sales_Analytics_Project\02_Python\03_sales_cleaned.csv"

df = pd.read_csv(file)

print("CSV rows:", len(df))
print("CSV columns:", len(df.columns))


# Rename columns
df = df.rename(columns={
    "Region_-_CM": "Region_CM",
    "e_INNotech_(Arcitech)": "e_INNotech_Arcitech",
    "j__MTL": "j_MTL",
    "Lock": "Lock_Value",
    "(Rs)_p_Screw": "Rs_p_Screw",
    "(Rs)_Handle": "Rs_Handle",
    "(Rs)_Sliding_Folding": "Rs_Sliding_Folding",
    "Avantech_With_Quadro(_Qty_)": "Avantech_With_Quadro_Qty"
})


# Replace "-" with NULL
df = df.replace(r'^\s*-\s*$', None, regex=True)

# Replace blank values with NULL
df = df.replace(r'^\s*$', None, regex=True)


# Numeric columns
numeric_columns = [
    "TOTAL_Sale",
    "KA_Regular",
    "KA_Silent",
    "TOTAL_KA",
    "b_SLIDE_ON",
    "c_Intermat",
    "d_Sensys",
    "Door_HW_Value",
    "e_INNotech",
    "e_INNotech_Arcitech",
    "f_Quardo",
    "g_Alu_Profile",
    "h_FR",
    "I_MPL",
    "j_MTL",
    "Lock_Value",
    "Total_Lock",
    "Lights",
    "n_BASKET",
    "CT_Value",
    "o_Rastex",
    "p_Screw",
    "Rs_p_Screw",
    "Rs_Handle",
    "Rs_Sliding_Folding",
    "Appliances",
    "Stone",
    "Onsys",
    "Hepo_Tele",
    "Avantech",
    "Avantech_With_Quadro_Qty"
]

for col in numeric_columns:
    df[col] = pd.to_numeric(df[col], errors="coerce")


# Convert NaN → None
df = df.astype(object).where(pd.notna(df), None)


# MySQL connection
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="ayan1112",
    database="sales_analytics"
)

cursor = connection.cursor()

print("Connected to MySQL!")


columns = list(df.columns)

column_names = ", ".join(f"`{col}`" for col in columns)

placeholders = ", ".join(["%s"] * len(columns))

query = f"""
INSERT INTO sales_data ({column_names})
VALUES ({placeholders})
"""

data = [
    tuple(row)
    for row in df.itertuples(index=False, name=None)
]

cursor.executemany(query, data)

connection.commit()

print("Records inserted:", cursor.rowcount)

cursor.close()
connection.close()

print("MySQL import completed!")