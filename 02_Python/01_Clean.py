import pandas as pd
import os

# ==========================================
# 1. Load raw data
# ==========================================

input_file = r"C:\Users\Admin\Documents\Sales_Analytics_Project\01_Raw Data\MT JAN'2024 to AUG'2026_Till 31st AUG'26.xlsb"

df = pd.read_excel(
    input_file,
    sheet_name="Main",
    engine="pyxlsb"
)

print("Raw data loaded!")
print("Original shape:", df.shape)

# ==========================================
# 2. Clean column names
# ==========================================

df.columns = (
    df.columns
    .str.strip()
    .str.replace(" ", "_")
    .str.replace(".", "", regex=False)
)

print("\nCleaned column names:")
print(df.columns.tolist())

# ==========================================
# 3. Remove duplicates
# ==========================================

print("\nDuplicates before cleaning:")
print(df.duplicated().sum())

df = df.drop_duplicates()

print("Duplicates after cleaning:")
print(df.duplicated().sum())

# ==========================================
# 4. Check missing values
# ==========================================

missing = df.isnull().sum()

print("\nMissing values:")
print(missing[missing > 0])

# ==========================================
# 5. Convert Month
# ==========================================

df["Month_num"] = pd.to_numeric(
    df["Month"],
    errors="coerce"
)

df["Month"] = pd.to_datetime(
    df["Month_num"],
    unit="D",
    origin="1899-12-30",
    errors="coerce"
)


# Desired format: Jan_24, Feb_24, Mar_24...
df["Month"] = df["Month"].dt.strftime("%b_%y")

# ==========================================
# 6. Clean TOTAL Sale
# ==========================================

df["TOTAL_Sale"] = pd.to_numeric(
    df["TOTAL_Sale"],
    errors="coerce"
)

df["TOTAL_Sale"] = df["TOTAL_Sale"].round()

# ==========================================
# 7. Check Sales
# ==========================================

print("\nNegative sales:")
print((df["TOTAL_Sale"] < 0).sum())

print("\nTotal Sales:")
print(df["TOTAL_Sale"].sum())

# ==========================================
# 8. Remove temporary column
# ==========================================

df = df.drop(columns=["Month_num"])

# ==========================================
# 9. Create output folder
# ==========================================

output_folder = r"C:\Users\Admin\Documents\Sales_Analytics_Project\02_Python"

os.makedirs(
    output_folder,
    exist_ok=True
)

# ==========================================
# 10. Save cleaned CSV
# ==========================================

output_file = os.path.join(
    output_folder,
    "03_sales_cleaned.csv"
)

df.to_csv(
    output_file,
    index=False
)

# ==========================================
# 11. Final Check
# ==========================================

print("\n===================================")
print("CLEANING COMPLETED")
print("===================================")

print("Final shape:", df.shape)

print("\nCleaned CSV:")
print(output_file)

print("\nFile exists:")
print(os.path.exists(output_file))

