import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
import os

file = r"C:\Users\Admin\Documents\Sales_Analytics_Project\02_Python\03_sales_cleaned.csv"

df=pd.read_csv(file)

print("=" * 60)
print("ADVANCED SALES DATA ANALYSIS")
print("=" * 60)

print("\nShape:", df.shape)
print(df.columns.tolist())

# ==========================================================
# 2. DATA PREPARATION
# ==========================================================

df["TOTAL_Sale"]=pd.to_numeric(
    df["TOTAL_Sale"],
    errors="coerce"
)
pd.set_option("display.float_format", "{:.0f}".format)

df["Year"] = pd.to_numeric(
    df["Year"],
    errors="coerce"
)


# ==========================================================
# 3. BUSINESS KPI
# ==========================================================

total_sales=df["TOTAL_Sale"].sum()

avg_sales=df["TOTAL_Sale"].mean()

median_sales=df["TOTAL_Sale"].median()

max_sales=df["TOTAL_Sale"].max()

min_sales=df["TOTAL_Sale"].min()

customer=df["Customer_Name"].nunique()

cities = df["City"].nunique()

regions = df["Region_-_CM"].nunique()

print("\n========== BUSINESS KPIs ==========")

print("Total Sales:",total_sales)
print("Average Sale:",avg_sales)
print("Median Sale:",median_sales)
print("Maximum Sale:",max_sales)
print("Minimum Sale:",min_sales)
print("Unique Customers:",customer)
print("Cities:",cities)
print("Regions:",regions)

# ==========================================================
# 4. YEAR-OVER-YEAR SALES
# ==========================================================

year=(
    df.groupby("Year")["TOTAL_Sale"]
    .sum().sort_index()
    )
print("\n========== YEARLY SALES ==========")
print(year)

yoy_growth = year.pct_change() * 100

print("\n========== YEAR-OVER-YEAR GROWTH ==========")
print(yoy_growth)

# ==========================================================
# 5. MONTHLY SALES TREND
# ==========================================================

# Group sales by month name
month = df.groupby(
    df["Month"].str[:3]
)["TOTAL_Sale"].sum()

# Correct month order
month_order = [
    "Jan", "Feb", "Mar", "Apr",
    "May", "Jun", "Jul", "Aug",
    "Sep", "Oct", "Nov", "Dec"
]

# Arrange in calendar order
month = month.reindex(month_order)

# Month-over-Month growth
monthly_growth = month.pct_change() * 100

# Create analysis table
monthly_analysis = pd.DataFrame({
    "Sales": month,
    "MoM_Growth_%": monthly_growth
})

print("\n========== MONTHLY SALES ==========")
print(monthly_analysis)

# ==========================================================
# 6. TOP CUSTOMERS
# ==========================================================

customer_sales = (
    df.groupby("Customer_Name")["TOTAL_Sale"]
    .sum()
    .sort_values(ascending=False)
)

print("\n========== TOP 10 CUSTOMERS ==========")
print(customer_sales.head(10))

# ==========================================================
# 7. CUSTOMER CONTRIBUTION %
# ==========================================================

customer_contribution = (
    customer_sales / total_sales * 100
).sort_values(ascending=False)

customer_analysis = pd.DataFrame({
    "Sales": customer_sales,
    "Contribution_%": customer_contribution
})

print("\n========== CUSTOMER CONTRIBUTION ==========")
print(customer_analysis.head(10))

# ==========================================================
# 8. PARETO ANALYSIS
# ==========================================================

pareto = customer_analysis.copy()

pareto["Cumulative_%"] = (
    pareto["Sales"].cumsum()
    / pareto["Sales"].sum()
    * 100
)

top_80_customers = (
    pareto["Cumulative_%"] <= 80
).sum()

print("\n========== PARETO ANALYSIS ==========")

print(
    "Customers generating approximately first 80% sales:",
    top_80_customers
)

print(pareto.head(15))

# ==========================================================
# 9. CITY PERFORMANCE
# ==========================================================

city_sales = (
    df.groupby("City")["TOTAL_Sale"]
    .sum()
    .sort_values(ascending=False)
)

print("\n========== TOP 15 CITIES ==========")
print(city_sales.head(15))



# ==========================================================
# 10. CUSTOMER GROUP ANALYSIS
# ==========================================================

customer_group_sales = (
    df.groupby("Customer_group")["TOTAL_Sale"]
    .agg(["sum", "mean", "count"])
    .sort_values("sum", ascending=False)
)

customer_group_sales.columns = [
    "Total_Sales",
    "Average_Sale",
    "Transactions"
]

print("\n========== CUSTOMER GROUP ==========")
print(customer_group_sales)

# ==========================================================
# 14. NEW VS REPEAT CUSTOMERS
# ==========================================================

customer_months = (
    df.groupby("Customer_Name")["Month"]
    .nunique()
)
new_customers = (customer_months == 1).sum()

repeat_customers = (customer_months > 1).sum()

print("\n========== CUSTOMER RETENTION ==========")

print("One-time Customers:", new_customers)

print("Repeat Customers:", repeat_customers)

print(
    "Repeat Customer Rate:",
    round(repeat_customers/customer*100,2)
    ,"%"
    )

# ==========================================================
# 15. VISUALIZATION — YEARLY SALES
# ==========================================================

plt.figure(figsize=(9, 5))

year.plot(kind="bar")

plt.title("Year-wise Sales")

plt.xlabel("Year")

plt.ylabel("Total Sales")

plt.xticks(rotation=0)

plt.tight_layout()

plt.show()

# ==========================================================
# 16. VISUALIZATION — TOP CUSTOMERS
# ==========================================================

plt.figure(figsize=(10, 6))

customer_sales.head(10).sort_values().plot(
    kind="barh"
)

plt.title("Top 10 Customers by Sales")

plt.xlabel("Sales")

plt.ylabel("Customer")

plt.tight_layout()

plt.show()

# ==========================================================
# 17. SAVE ANALYSIS OUTPUTS
# ==========================================================

import os

output_folder = r"C:\Users\Admin\Documents\Sales_Analytics_Project\02_Python"

os.makedirs(output_folder, exist_ok=True)

customer_analysis.to_csv(
    os.path.join(output_folder, "05_customer_analysis.csv"),
    index=False
)

monthly_analysis.to_csv(
    os.path.join(output_folder, "07_monthly_analysis.csv"),
    index=False
)


city_sales.to_csv(
    os.path.join(output_folder,"08_city_analysis.csv"),
    index=False
)
print("All files saved successfully!")

print("\n==============================================")
print("ADVANCED ANALYSIS COMPLETED")
print("==============================================")

print("Analysis files created successfully!")