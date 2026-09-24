CREATE DATABASE sales_analytics;
use sales_analytics;

CREATE TABLE sales_data (
    Month VARCHAR(20),
    QTR VARCHAR(20),
    Year INT,
    Cust_No VARCHAR(50),
    Customer_Name VARCHAR(255),
    Region_CM VARCHAR(100),
    Data_Ctg_1 VARCHAR(100),
    City VARCHAR(100),
    ZONE VARCHAR(100),
    AM_Name VARCHAR(150),
    RM_Name VARCHAR(150),
    Customer_group VARCHAR(150),

    TOTAL_Sale DECIMAL(18,2),

    KA_Regular DECIMAL(18,2),
    KA_Silent DECIMAL(18,2),
    TOTAL_KA DECIMAL(18,2),

    b_SLIDE_ON DECIMAL(18,2),
    c_Intermat DECIMAL(18,2),
    d_Sensys DECIMAL(18,2),

    Door_HW_Value DECIMAL(18,2),

    e_INNotech DECIMAL(18,2),
    e_INNotech_Arcitech DECIMAL(18,2),
    f_Quardo DECIMAL(18,2),
    g_Alu_Profile DECIMAL(18,2),
    h_FR DECIMAL(18,2),
    I_MPL DECIMAL(18,2),
    j_MTL DECIMAL(18,2),

    Lock_Value DECIMAL(18,2),
    Total_Lock DECIMAL(18,2),

    Lights DECIMAL(18,2),
    n_BASKET DECIMAL(18,2),

    CT_Value DECIMAL(18,2),

    o_Rastex DECIMAL(18,2),
    p_Screw DECIMAL(18,2),

    Rs_p_Screw DECIMAL(18,2),
    Rs_Handle DECIMAL(18,2),
    Rs_Sliding_Folding DECIMAL(18,2),

    Appliances DECIMAL(18,2),
    Stone DECIMAL(18,2),
    Onsys DECIMAL(18,2),
    Hepo_Tele DECIMAL(18,2),
    Avantech DECIMAL(18,2),
    Avantech_With_Quadro_Qty DECIMAL(18,2)
);

DESCRIBE sales_data;

#Total rows
SELECT COUNT(*) AS total_rows
FROM sales_data;

#View data
select * from sales_data
limit 10;

#Check years
select distinct year
from sales_data
order by year;

#Check regions
select distinct Region_CM
from sales_data
order by Region_Cm;

#Check customer groups
select distinct Customer_Group
from sales_data
order by Customer_Group;

#Total Sales
SELECT
    round(sum(TOTAL_Sale),0) AS Total_Sales
FROM sales_data;

#AVg sales 
select
	 round(avg(TOTAL_Sale),4) as AVG_Sales
from sales_data;

#Highest sale
select
     round(max(TOTAL_Sale),0) as Max_Sales
from sales_data;

#Lowest sale
select
     round(min(TOTAL_Sale),0) as Min_Sales
from sales_data;

#Number of customers
select
      count(distinct TOTAL_Sale)as Total_Customers
from sales_data;      

#Total sales by year     
select
     year,
    round(sum(TOTAL_Sale),0) as Total_Sales
from sales_data
group by year
order by year;     

#Average monthly sales by year
select
      year,
      round(
            case
                when year in(2024,2025) then sum(TOTAL_Sale)/12
                when year =2026 then sum(TOTAL_Sale)/8
                end,
                2)as avg_Mon_sales
from sales_data
group by year
order by year;

#2024 average monthly sales
select 
     year,
     round(sum(TOTAL_Sale)/12,2) as avg_sales_2024
from sales_data
where year=2024;     
  
#2025 average monthly sales
 select 
     year,
     round(sum(TOTAL_Sale)/12,2) as avg_sales_2025
from sales_data
where year=2025;    

#2026 average monthly sales
select 
     year,
     round(sum(TOTAL_Sale)/8,0) as avg_sales_2026
from sales_data
where year=2026;    

#Monthly sales
SELECT
    Month,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Month
ORDER BY STR_TO_DATE(Month, '%b_%y');

#Highest sales month
select 
     month,
     round(sum(TOTAL_Sale),0) as total_sales
from sales_data
group by month
order by total_sales desc
limit 1;     

#Lowest sales month	
select 
     month,
     round(sum(TOTAL_Sale),0) as total_sales
from sales_data
group by month
order by total_sales asc
limit 1; 

#Sales by quarter
SELECT
    QTR,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY QTR
ORDER BY QTR;
        
#Year + Quarter
SELECT
    Year,
    QTR,
    round(SUM(TOTAL_Sale),0) AS Total_Sales
FROM sales_data
GROUP BY Year, QTR
ORDER BY Year, QTR;
 
# Lowest Quater sale
SELECT
    Year,
    QTR,
    round(SUM(TOTAL_Sale),0) AS Total_Sales
FROM sales_data
GROUP BY Year, QTR
ORDER BY year asc
limit 1;  

#Highest Quater sale
SELECT
    Year,
    QTR,
    round(SUM(TOTAL_Sale),0) AS Total_Sales
FROM sales_data
GROUP BY Year, QTR
ORDER BY year desc
limit 1;  

#Total sales by customer
SELECT
    Customer_Name,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;

#Top 10 customers
SELECT
    Customer_Name,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

#Top 20 customers
SELECT
    Customer_Name,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 20;

#Customer transaction count
SELECT
    Customer_Name,
    COUNT(*) AS Transactions,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;

#Customers active in more than one month
SELECT
    Customer_Name,
    COUNT(DISTINCT Month) AS Active_Months,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
HAVING COUNT(DISTINCT Month) > 1
ORDER BY Total_Sales DESC;

#Number of repeat customers
SELECT
    COUNT(*) AS Repeat_Customers
FROM (
    SELECT
        Customer_Name
    FROM sales_data
    GROUP BY Customer_Name
    HAVING COUNT(DISTINCT Month) > 1
) AS repeat_customer;

#Sales by city
SELECT
    City,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY City
ORDER BY Total_Sales DESC;

#Customer Group Analysis
SELECT
    Customer_group,
    COUNT(DISTINCT Customer_Name) AS Customers,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Customer_group
ORDER BY Total_Sales DESC;

#AM Analysis
SELECT
    AM_Name,
    COUNT(DISTINCT Customer_Name) AS Customers,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY AM_Name
ORDER BY Total_Sales DESC;

#RM Analysis
SELECT
    RM_Name,
    COUNT(DISTINCT Customer_Name) AS Customers,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY RM_Name
ORDER BY Total_Sales DESC;

#Product Analysis
SELECT
    SUM(TOTAL_KA) AS TOTAL_KA,
    SUM(Door_HW_Value) AS Door_HW,
    SUM(Total_Lock) AS Total_Lock,
    SUM(Lights) AS Lights,
    SUM(CT_Value) AS CT_Value,
    SUM(Appliances) AS Appliances,
    SUM(Stone) AS Stone,
    SUM(Onsys) AS Onsys,
    SUM(Hepo_Tele) AS Hepo_Tele,
    SUM(Avantech) AS Avantech
FROM sales_data;

#Product Sales by Year
SELECT
    Year,
    SUM(TOTAL_KA) AS TOTAL_KA,
    SUM(Door_HW_Value) AS Door_HW,
    SUM(Total_Lock) AS Total_Lock,
    SUM(Lights) AS Lights,
    SUM(CT_Value) AS CT_Value,
    SUM(Appliances) AS Appliances,
    SUM(Stone) AS Stone,
    SUM(Onsys) AS Onsys,
    SUM(Hepo_Tele) AS Hepo_Tele,
    SUM(Avantech) AS Avantech
FROM sales_data
GROUP BY Year
ORDER BY Year;


#Top Transactions
SELECT
    Customer_Name,
    City,
    Region_CM,
    Month,
    TOTAL_Sale
FROM sales_data
ORDER BY TOTAL_Sale DESC
LIMIT 10;

#Year-over-Year Growth %
WITH yearly_sales AS (
    SELECT
        Year,
        SUM(TOTAL_Sale) AS Total_Sales
    FROM sales_data
    GROUP BY Year
)
SELECT
    Year,
    Total_Sales,
    LAG(Total_Sales) OVER (ORDER BY Year) AS Previous_Year_Sales,
    ROUND(
        (Total_Sales - LAG(Total_Sales) OVER (ORDER BY Year))
        / LAG(Total_Sales) OVER (ORDER BY Year) * 100,
        2
    ) AS YoY_Growth_Percent
FROM yearly_sales
ORDER BY Year;


#Monthly Sales Growth
WITH monthly_sales AS (
    SELECT
        Year,
        Month,
        SUM(TOTAL_Sale) AS Sales
    FROM sales_data
    GROUP BY Year, Month
)
SELECT
    Year,
    Month,
    Sales,
    LAG(Sales) OVER (
        ORDER BY Year, Month
    ) AS Previous_Month_Sales,
    ROUND(
        (Sales - LAG(Sales) OVER (ORDER BY Year, Month))
        / LAG(Sales) OVER (ORDER BY Year, Month) * 100,
        2
    ) AS Growth_Percent
FROM monthly_sales
ORDER BY Year, Month;

#Customer Ranking
SELECT
    Customer_Name,
    SUM(TOTAL_Sale) AS Total_Sales,
    RANK() OVER (
        ORDER BY SUM(TOTAL_Sale) DESC
    ) AS Sales_Rank
FROM sales_data
GROUP BY Customer_Name
ORDER BY Sales_Rank;

#Top 3 Customers in Every Region
WITH customer_region_sales AS (
    SELECT
        Region_CM,
        Customer_Name,
        SUM(TOTAL_Sale) AS Total_Sales
    FROM sales_data
    GROUP BY Region_CM, Customer_Name
),
ranked_customers AS (
    SELECT
        Region_CM,
        Customer_Name,
        Total_Sales,
        ROW_NUMBER() OVER (
            PARTITION BY Region_CM
            ORDER BY Total_Sales DESC
        ) AS Customer_Rank
    FROM customer_region_sales
)
SELECT
    Region_CM,
    Customer_Name,
    Total_Sales,
    Customer_Rank
FROM ranked_customers
WHERE Customer_Rank <= 3
ORDER BY Region_CM, Customer_Rank;

#Customer Contribution %
WITH customer_sales AS (
    SELECT
        Customer_Name,
        SUM(TOTAL_Sale) AS Customer_Sales
    FROM sales_data
    GROUP BY Customer_Name
)
SELECT
    Customer_Name,
    Customer_Sales,
    ROUND(
        Customer_Sales /
        SUM(Customer_Sales) OVER () * 100,
        2
    ) AS Contribution_Percent
FROM customer_sales
ORDER BY Customer_Sales DESC;

#Best Month for Each Year
WITH monthly_sales AS (
    SELECT
        Year,
        Month,
        SUM(TOTAL_Sale) AS Sales
    FROM sales_data
    GROUP BY Year, Month
),
ranked AS (
    SELECT
        Year,
        Month,
        Sales,
        ROW_NUMBER() OVER (
            PARTITION BY Year
            ORDER BY Sales DESC
        ) AS rn
    FROM monthly_sales
)
SELECT
    Year,
    Month,
    Sales
FROM ranked
WHERE rn = 1
ORDER BY Year;

#Worst Month for Each Year
WITH monthly_sales AS (
    SELECT
        Year,
        Month,
        SUM(TOTAL_Sale) AS Sales
    FROM sales_data
    GROUP BY Year, Month
),
ranked AS (
    SELECT
        Year,
        Month,
        Sales,
        ROW_NUMBER() OVER (
            PARTITION BY Year
            ORDER BY Sales ASC
        ) AS rn
    FROM monthly_sales
)
SELECT
    Year,
    Month,
    Sales
FROM ranked
WHERE rn = 1
ORDER BY Year;

#Customer First and Last Purchase
SELECT
    Customer_Name,
    MIN(Month) AS First_Purchase,
    MAX(Month) AS Last_Purchase,
    SUM(TOTAL_Sale) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;