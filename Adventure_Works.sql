create Database Adventure_works;
use Adventure_works;

select count(*) from sales;
select * from sales;

update sales
SET OrderDateKey = STR_TO_DATE(OrderDateKey,'%d-%m-%Y');

Alter table sales
modify orderDateKey Date;
describe sales;

Select count(*) from Products;
select * from products;

select count(*) from customer;
select * from customer;

-- 	Q1:Lookup the productname from the Product sheet to Sales sheet.

select distinct productname from sales;

-- Q2:Lookup the Customerfullname from the Customer and Unit Price from Product sheet to Sales sheet.
 SELECT CustomerFullName, UnitPrice from sales;
 
 -- Q3:calcuate the following fields from the Orderdatekey field 

-- A. Year
select orderdatekey ,year from sales;

-- B. MonthNumber
select orderdatekey ,year, `MonthNo.` from sales;

-- C.Monthfullname
select orderdatekey ,year, `MonthNo.`, MonthFullName from sales;

-- D.Quarter(Q1,Q2,Q3,Q4)
select orderdatekey ,year, `MonthNo.`, MonthFullName, Quarter from sales;

-- E. YearMonth (YYYY-MMM)
select orderdatekey, year,`MonthNo.`,Quarter,YearMonth from sales;

-- F. Weekdayno
select orderdatekey, year,`MonthNo.`,Quarter,YearMonth,`Weekdayno.` from sales;

-- G.Weekdayname
select orderdatekey, year,`MonthNo.`,Quarter,YearMonth,`Weekdayno.`,Weekdayname 
from sales;

-- H.FinancialMOnth
select orderdatekey, year,`MonthNo.`,Quarter,YearMonth,`Weekdayno.`,Weekdayname,
FinancialMonth from sales;

-- I. Financial Quarter 
select orderdatekey, year,`MonthNo.`,Quarter,YearMonth,`Weekdayno.`,Weekdayname,
FinancialMonth,`Financial Quarter` from sales;

-- KPI4.Calculate the Sales amount uning the columns(unit price,order quantity,unit discount)
select  distinct(UnitPrice) , count(OrderQuantity) as total_orders from sales
group by unitPrice;

-- KPI5.Calculate the Productioncost uning the columns(unit cost ,order quantity)
select distinct(unitPrice),TotalProductCost as ProductionCost, 
count(OrderQuantity) as total_orders 
from sales
group by unitprice,TotalProductCost;

-- 6.Calculate the profit.
select ProductKey, ProductName, UnitPrice, OrderQuantity,
ProductStandardCost as UnitCost,
ProductStandardCost * orderQuantity as TotalProductCost,
SalesAmount,
round(SalesAmount - (ProductStandardCost * orderQuantity),2) as Profit
from sales;

SELECT concat(Round(sum(profit)/1000000,2),"M") as total_profit from sales;

-- KPI7 : Monthwise sales
select MonthFullName , CONCAT(ROUND(sum(salesamount)/1000,2),"K") from sales
group by MonthFullName;

-- kpi8 : YearWise Sales
select Year, concat(round(sum(salesamount)/1000,2),"K") from sales
group by year;

-- KPI9: QuarterWise Sales
select quarter , concat(round(sum(salesamount)/1000,2),"K") from sales
group by quarter;

-- KPI10: Monthly sales and production cost
Select monthfullname , concat(round(sum(salesAmount)/1000000,2),"M") as total_sale, 
CONCAT(round(sum(TotalProductCost)/1000000,2),"M") as total_production_cost from sales
group by monthfullname;

-- KPI11: performance by products,customers and Regions
Select distinct productName, count(customerkey) as customer_count,SalesTerritoryRegion
from sales
group by productname, SalesTerritoryRegion;

-- KPI12:Total Customers
Select count(distinct customerkey) as total_customer from sales;

-- Kpi13: Total Quantity
select concat(ROUND(count(orderQuantity)/1000,2),"K") as total_orders from sales;

-- KPI14: Total Regions
select count(distinct salesTerritoryRegion) as Total_Regions from sales; 

-- kpi15: Total Countries:
select count(distinct SalesTerritoryCountry) as Total_Countries from sales;

-- KPI16: Total Sales
select concat(round(sum(salesAmount)/1000,2),"k") as total_sales from sales;

-- kpi17: Top 10 most profitable Products
select
EnglishProductName,
concat(
  round(sum(salesamount - totalproductcost) / 1000,2),
"k"
) as total_profit
from sales join products using(productKey)
group by EnglishProductName
order by sum(salesamount - totalproductcost) desc 
limit 10;

-- kpi 18: TOP 10 customers with highest sales values
select customerFullName ,
concat(
      round(sum(salesamount) / 1000 ,2),
      "k"
) as total_amount
from sales 
group by customerFullName
order by sum(salesamount) desc
limit 10;

-- KPI 19: TOP 5 regions by sales percentage
select SalesTerritoryRegion, 
round(
   sum(salesAmount) * 100 /
   sum(sum(salesAmount)) over(),
   2
  ) as sales_percentage
from sales
group by SalesTerritoryRegion
order by sum(salesAmount) desc
limit 5