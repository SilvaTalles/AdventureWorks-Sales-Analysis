-- Exploratory Analysis

select top 10 * 
from Sales.SalesOrderHeader

select top 10 * 
from Sales.SalesOrderDetail

select top 10 * 
from Production.Product

select top 10 * 
from Sales.Customer
go


-- Creating a single view to facilitate all downstream analysis.

create or alter view vw_SalesFact as 
with cteBase as (
    select soh.SalesOrderID,
        soh.OrderDate,
        soh.DueDate,
        soh.ShipDate,
        soh.TerritoryID,
        soh.OnlineOrderFlag,
        soh.SalesPersonID,
        sod.SalesOrderDetailID,
        sod.ProductID,
        sod.OrderQty,
        sod.LineTotal,
        p.Name AS ProductName,
        p.ProductNumber,
        p.ProductSubcategoryID,
        p.ListPrice,
        p.StandardCost,
        c.CustomerID,
        c.PersonID,
        c.StoreID,
        st.Name AS TerritoryName,
        st.CountryRegionCode
        from Sales.SalesOrderHeader soh 
            join Sales.SalesOrderDetail sod on soh.SalesOrderID = sod.SalesOrderID
            left join Production.Product p on sod.ProductID = p.ProductID
            left join Sales.Customer c on soh.CustomerID = c.CustomerID
            left join Sales.SalesTerritory st on soh.TerritoryID = st.TerritoryID
)
select SalesOrderID,
    SalesOrderDetailID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    DATENAME(month, OrderDate) AS OrderMonthName,
    TerritoryID,
    TerritoryName,
    CountryRegionCode,
    CustomerID,
    PersonID,
    StoreID,
    ProductID,
    ProductName,
    ProductNumber,
    ProductSubcategoryID,
    OrderQty,
    LineTotal AS Revenue,
    -- Calculating profit. If StandardCost null, set to 0 and mark as unknown */
    COALESCE(LineTotal - (COALESCE(StandardCost,0) * OrderQty), LineTotal) AS Profit,
    case
        -- When a storeID is registered then b2b, if a personID then b2c
        WHEN StoreID IS NOT NULL THEN 'B2B' 
        WHEN PersonID IS NOT NULL THEN 'B2C'
        ELSE 'Unknown'
    end as CustomerType,
    -- Renaming online orders
    case when OnlineOrderFlag = 1 then 'Online' else 'Offline' end as SalesChannel,
    ShipDate,
    DATEDIFF(day, OrderDate, ShipDate) AS FulfillmentDays
from cteBase
go

----------------------------------------------------------
-- Checking data quality

-- Missing values
select count(*) as TotalRows,
sum(case when OrderDate is null then 1 else 0 end) as Missing_OrderDate,
sum(case when Revenue is null then 1 else 0 end) as Missing_Revenue,
sum(case when Profit is null then 1 else 0 end) as Missing_Profit,
sum(case when CustomerType is null then 1 else 0 end) as Missing_CustomerType,
sum(case when ProductID is null then 1 else 0 end) as Missing_ProductID
from vw_SalesFact
-- There are no missing values

-- Negative values
select count(*) as TotalRows,
    sum(case when Revenue < 0 then 1 else 0 end) as Negative_Revenue,
    sum(case when Profit < 0 then 1 else 0 end) as Negative_Profit
from vw_SalesFact
-- No negative revenue, and 29161 negative profit 
-- The negative profits could be due high costs or promotions

-- Duplicates
select SalesOrderID,
    SalesOrderDetailID,
    count(*) as DuplicateCount
from vw_SalesFact
group by SalesOrderID, SalesOrderDetailID
having count(*) > 1
-- There are no duplicates

-- Checking the profit and revenue for each product

select ProductName,
    sum(Revenue) as TotalRevenue,
    sum(Profit) as TotalProfit,
    count(*) as #Orders
from vw_SalesFact
group by ProductName 
order by TotalProfit desc
-- Mountain-200 black and silver are the top-heavy products

-- Separating b2b and b2c
select CustomerType,
    count(*) as Orders,
    sum(Revenue) as TotalRevenue,
    sum(Profit) as TotalProfit
from vw_SalesFact
group by CustomerType
-- B2B presents Loss and B2C profit

-- Revenue and profit over time

select OrderYear,
    OrderMonthName,
    sum(Revenue) as TotalRevenue,
    sum(Profit) as TotalProfit
from vw_SalesFact
group by OrderYear, OrderMonth, OrderMonthName
order by OrderYear, OrderMonth

-- B2B vs B2C performance

select CustomerType,
    sum(Revenue) as TotalRevenue,
    sum(Profit) as TotalProfit,
    count(distinct SalesOrderid) as #Orders
from vw_SalesFact
group by CustomerType

-- Regional Sales Analysis
select TerritoryName,
    CountryRegionCode,
    sum(Revenue) as TotalRevenue,
    sum(Profit) as TotalProfit
from vw_SalesFact
where CountryRegionCode = 'US'
group by TerritoryName, CountryRegionCode
order by TotalProfit desc
