use Salesdb
# Display all records
select * from Sales

# Find total sales
select SUM(Sales) AS Total_Sales from Sales

# Find total profit
select SUM(Profit) AS Total_Profit from Sales

#category-wise sales
select 
	Category,
	SUM(Sales) AS Total_Sales
from Sales
Group by Category;

#Region wise sales
Select
	Region,
	SUM(Sales) AS Total_Sales
from Sales
Group by Region;

#Top 5 Products
SELECT Top 5
    [Product_Name],
	SUM(sales) AS Total_Sales
from Sales 
Group by [Product_Name]
Order by Total_Sales DESC;

#Monthy Sales analysis

SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTH(Order_Date) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM dbo.Sales
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date)
ORDER BY
    Sales_Year,
    Sales_Month;

# Top 10 Customer

SELECT TOP 10
    [Customer_Name],
    SUM(Sales) AS Total_Sales
from Sales
Group by [Customer_Name]
Order by Total_Sales DESC;

# Loss -making products

SELECT
    [Product_Name],
    SUM(profit) AS Total_profit
From sales
Group by [Product_Name]
Having SUM(profit) < 0
Order by Total_profit;

# profit by category
SELECT
    Category,
    SUM(Profit) AS Total_Profit
from sales
group by Category;







