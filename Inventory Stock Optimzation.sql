-- DATA CLEANING FOR INVENTORY DATA



-- DATA IMPORT VALIDATION
SELECT COUNT (*) AS Total_Inventory_Rows
FROM retail_inventory_ml_apl;

-- DATA QUALITY ASSESSMENT
SELECT DB_NAME () AS Current_Database; 

-- MISSING VALUES
SELECT TOP 0 *
FROM retail_inventory_ml_apl;

SELECT
    SUM(CASE WHEN Start_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Start_Date,
    SUM(CASE WHEN End_Date IS NULL THEN 1 ELSE 0 END) AS Missing_End_Date,
    SUM(CASE WHEN Stock_Status IS NULL THEN 1 ELSE 0 END) AS Missing_Stock_Status,
    SUM(CASE WHEN Supplier IS NULL THEN 1 ELSE 0 END) AS Missing_Supplier,
    SUM(CASE WHEN Product_No IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Number,
    SUM(CASE WHEN Product_Description IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Description,
    SUM(CASE WHEN Product_Division IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Division,
    SUM(CASE WHEN Product_Category IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Category,
    SUM(CASE WHEN Product_Subcategory IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Subcategory,
    SUM(CASE WHEN Product_Segment IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Segment,
    SUM(CASE WHEN Store IS NULL THEN 1 ELSE 0 END) AS Missing_Store,
    SUM(CASE WHEN Store_Type IS NULL THEN 1 ELSE 0 END) AS Missing_Store_Type,
    SUM(CASE WHEN Sales_Channel IS NULL THEN 1 ELSE 0 END) AS Missing_Sales_Channel,
    SUM(CASE WHEN Qty_on_hand IS NULL THEN 1 ELSE 0 END) AS Missing_Quantity_on_Demand,
    SUM(CASE WHEN Stocks_Selling_Amount IS NULL THEN 1 ELSE 0 END) AS Missing_Stock_Selling_Amount,
    SUM(CASE WHEN Cost_of_Stocks IS NULL THEN 1 ELSE 0 END) AS Missing_Stock_of_Goods,
    SUM(CASE WHEN Stock_Unit_Selling_Price IS NULL THEN 1 ELSE 0 END) AS Missing_Units_Selling_Price,
    SUM(CASE WHEN Stock_Unit_Cost_Price IS NULL THEN 1 ELSE 0 END) AS Missing_Units_Cost_Price
FROM retail_inventory_ml_apl;

-- DUPLICATE RECORDS
SELECT
    COUNT(*) AS Number_of_Records
FROM retail_inventory_ml_apl
GROUP BY
    Start_Date,
    End_Date,
    Stock_Status,
    Supplier,
    Product_No,
    Product_Description,
    Product_Division,
    Product_Category,
    Product_Subcategory,
    Product_Segment,
    Store,
    Store_Type,
    Sales_Channel,
    QTY_On_Hand,
    Stocks_Selling_Amount,
    Cost_of_Stocks,
    Stock_Unit_Selling_Price,
    Stock_Unit_Cost_Price 
HAVING COUNT(*) > 1;

-- INCORRECT DATA TYPE
    SELECT 
     Start_Date,
     End_Date,
TRY_CONVERT (date, Start_Date, 103) AS Corrected_Start_Date,
     TRY_CONVERT (date, End_Date, 103) AS Corrected_End_Date
FROM retail_inventory_ml_apl;    

 -- CHECKING FOR NEGATIVE VALUES
 SELECT 
      Product_No,
      Qty_on_hand,
      Stocks_Selling_Amount,
      Cost_of_Stocks,
      Stock_Unit_Selling_Price,
      Stock_Unit_Cost_Price
FROM retail_inventory_ml_apl
WHERE 
Qty_on_hand < 0
OR Stocks_Selling_Amount < 0
OR Stock_Unit_Cost_Price < 0
OR Stock_Unit_Selling_Price < 0
OR Cost_of_Stocks < 0; 

-- INCONSISTENT PRODUCT NUMBER AND STORE IDs
SELECT DISTINCT
       Product_No,
       TRIM (Product_No) AS Clean_Product_No,
       UPPER(TRIM (Product_No)) AS Standard_Product_Number
FROM retail_inventory_ml_apl;

SELECT DISTINCT
          Store,
          TRIM (Store) AS Clean_Store,
          UPPER(TRIM (Store)) AS Standard_Store
FROM retail_inventory_ml_apl;




-- DATA CLEANING SALES DATA




-- DATA IMPORT VALIDATION
SELECT COUNT (*) AS Total_Sales_Rows
FROM retail_sales_ml_apl;

-- MISSING VALUES
SELECT TOP 0 *
FROM retail_sales_ml_apl;

SELECT
    SUM(CASE WHEN Transaction_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Transaction_Date,
    SUM(CASE WHEN Sales_Type IS NULL THEN 1 ELSE 0 END) AS Missing_Sales_Type,
    SUM(CASE WHEN Is_Return IS NULL THEN 1 ELSE 0 END) AS Missing_Is_Return,
    SUM(CASE WHEN Reason_of_Return IS NULL THEN 1 ELSE 0 END) AS Missing_Reason_of_Return,
    SUM(CASE WHEN Supplier IS NULL THEN 1 ELSE 0 END) AS Missing_Supplier,
    SUM(CASE WHEN Product_No IS NULL THEN 1 ELSE 0 END) AS Missing_Product_No,
    SUM(CASE WHEN Product_Description IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Description,
    SUM(CASE WHEN Product_Division IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Division,
    SUM(CASE WHEN Product_Category IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Category,
    SUM(CASE WHEN Product_Subcategory IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Subcategory,
    SUM(CASE WHEN Product_Segment IS NULL THEN 1 ELSE 0 END) AS Missing_Product_Segment,
    SUM(CASE WHEN Store IS NULL THEN 1 ELSE 0 END) AS Missing_Store,
    SUM(CASE WHEN Sales_Channel IS NULL THEN 1 ELSE 0 END) AS Missing_Sales_Channel,
    SUM(CASE WHEN Qty_Sold IS NULL THEN 1 ELSE 0 END) AS Missing_Quantity_Sold,
    SUM(CASE WHEN Sales_Amount IS NULL THEN 1 ELSE 0 END) AS Missing_Sales_Amount,
    SUM(CASE WHEN Cogs IS NULL THEN 1 ELSE 0 END) AS Missing_Cogs,
    SUM(CASE WHEN Number_of_Transactions IS NULL THEN 1 ELSE 0 END) AS Missing_Number_of_Transactions
    FROM retail_sales_ml_apl;

-- DUPLICATE RECORDS
SELECT
    COUNT(*) AS Number_of_Records
FROM retail_sales_ml_apl
GROUP BY
    Transaction_Date,
    Sales_Type,
    Is_Return,
    Reason_of_Return, 
    Supplier,
    Product_No,
    Product_Description,
    Product_Division,
    Product_Category,
    Product_Subcategory,
    Product_Segment,
    Store,
    Sales_Channel,
    Qty_Sold,
    Sales_Amount,
    Cogs,
    Number_of_Transactions 
HAVING COUNT (*) > 1;

-- INCORRECT DATA TYPE
    SELECT 
     Transaction_Date,
     TRY_CONVERT (date, Transaction_Date, 103) AS Corrected_Start_Date
     FROM retail_sales_ml_apl;    

 -- CHECKING FOR NEGATIVE VALUES
 SELECT 
      Product_No,
      Qty_Sold,
      Sales_Amount,
      Cogs
      FROM retail_sales_ml_apl
WHERE 
Qty_Sold < 0
OR Sales_Amount < 0
OR Cogs < 0;


-- INCONSISTENT PRODUCT NUMBER AND STORE IDs
SELECT DISTINCT
       Product_No,
       TRIM (Product_No) AS Clean_Product_No,
       UPPER(TRIM (Product_No)) AS Standard_Product_Number
FROM retail_inventory_ml_apl;

SELECT DISTINCT
          Store,
          TRIM (Store) AS Clean_Store,
          UPPER(TRIM (Store)) AS Standard_Store
FROM retail_inventory_ml_apl;


-- EXPLORATORY DATA ANALYSIS

-- TOTAL INVENTORY IN HAND 

SELECT
      SUM (Qty_on_hand) AS Total_Inventory_In_Hand
FROM retail_inventory_ml_apl;


-- PRODUCTS WITH HIGHEST STOCKS
SELECT 
      Product_No,
      SUM (Qty_on_hand) AS Most_Inventory_With_High_Stock
FROM retail_inventory_ml_apl
GROUP BY 
     Product_No
ORDER BY SUM (Qty_on_hand) DESC; 

-- STORES WITH THE MOST INVENTORY
SELECT 
     Store,
     SUM (Qty_on_hand) AS Stores_With_Most_Inventory
FROM retail_inventory_ml_apl
GROUP BY Store
ORDER BY SUM (Qty_on_hand) DESC;



-- PRODUCTS LIKELY OUT OF DEMAND 
SELECT 
    Product_No,
    Store,
    Start_Date,
    End_Date,
    SUM (Qty_on_hand) AS Total_Stock_Available
FROM retail_inventory_ml_apl
GROUP BY 
     Product_No,
     Store,
     Start_Date,
     End_Date;
     
SELECT 
    Product_No,
    Store,
    Transaction_Date,
    SUM (Qty_Sold) AS Total_Sales
FROM retail_sales_ml_apl
GROUP BY 
     Product_No,
     Store,
     Transaction_Date;
     

-- PRODUCTS WITH EXCESSIVE INVENTORY AND STOCK SHORTAGE 
WITH Inventory_Summary AS ( 
  SELECT 
   Product_No,
   Store,
   MAX ([Product_Category]) AS Product_Category,
   SUM (Qty_on_hand) AS Available_Stock
 FROM retail_inventory_ml_apl
 GROUP BY 
    Product_No,
    Store,
    Product_Category
    ), 
 Sales_Summary AS (
  SELECT 
    Product_No,
    Store,
    Product_Category,
    SUM (Qty_Sold) AS Total_Quantity_Sold
  FROM  retail_sales_ml_apl
  GROUP BY 
     Product_No,
     Store,
     Product_Category
     )
SELECT
    Inventory.Product_No,
    Inventory.Store,
    Inventory.Available_Stock,
    Sales.Total_Quantity_Sold
 FROM Inventory_Summary AS Inventory
LEFT JOIN Sales_Summary AS Sales
ON Inventory.[Product_No] = Sales.[Product_No]
    AND Inventory.Store = Sales.Store
ORDER BY Inventory.[Available_Stock] DESC;


WITH sales_pace AS (
    SELECT
        s.Product_No,
        s.Store,
        MAX(s.Product_Description) AS Product_Description,
        MAX(s.Supplier) AS Supplier,
        MAX(s.Product_Category) AS Product_Category,
        SUM(CAST(s.Qty_Sold AS BIGINT)) AS total_units_sold,
        COUNT(DISTINCT s.Transaction_Date) AS active_sales_days,
        CAST(SUM(CAST(s.Qty_Sold AS FLOAT)) AS FLOAT)
            / NULLIF(COUNT(DISTINCT s.Transaction_Date), 0) AS daily_sales_velocity
    FROM retail_sales_ml_apl AS s
    WHERE s.Is_Return = 0
      AND s.Qty_Sold IS NOT NULL
      AND s.Qty_Sold > 0
    GROUP BY
        s.Product_No,
        s.Store
),
latest_inventory AS (
    SELECT
        i.Product_No,
        i.Store,
        CAST(i.Qty_on_hand AS BIGINT) AS current_stock,
        i.Start_Date,
        i.End_Date,
        ROW_NUMBER() OVER (
            PARTITION BY i.Product_No, i.Store
            ORDER BY i.End_Date DESC, i.Start_Date DESC
        ) AS rn
    FROM retail_inventory_ml_apl AS i
    WHERE i.Qty_on_hand IS NOT NULL
)
SELECT
    sp.Product_No,
    sp.Store,
    sp.Product_Description,
    sp.Supplier,
    sp.Product_Category,
    sp.total_units_sold,
    sp.active_sales_days,
    ROUND(CAST(sp.daily_sales_velocity AS FLOAT), 2) AS avg_daily_sales,
    li.current_stock,
    li.End_Date AS latest_inventory_end_date,
    CASE
        WHEN li.current_stock > 0 AND sp.daily_sales_velocity > 0
            THEN ROUND(CAST(li.current_stock AS FLOAT) / CAST(sp.daily_sales_velocity AS FLOAT), 1)
        WHEN li.current_stock <= 0
            THEN 0
        ELSE NULL
    END AS days_of_supply,
    CASE
        WHEN li.current_stock < 0
            THEN 'Negative Stock Anomaly'
        WHEN li.current_stock = 0
            THEN 'Out of Stock'
        WHEN (CAST(li.current_stock AS FLOAT) / NULLIF(sp.daily_sales_velocity, 0)) <= 7
            THEN 'High Stockout Risk'
        WHEN (CAST(li.current_stock AS FLOAT) / NULLIF(sp.daily_sales_velocity, 0)) <= 14
            THEN 'Watchlist'
        ELSE 'Healthy Stock'
    END AS stockout_risk_status
FROM sales_pace AS sp
INNER JOIN latest_inventory AS li
    ON sp.Product_No = li.Product_No
   AND sp.Store = li.Store
WHERE li.rn = 1
ORDER BY
    CASE WHEN li.current_stock < 0 THEN 1 ELSE 0 END,
    days_of_supply ASC,
    avg_daily_sales DESC;



   WITH sales_pace AS (
    SELECT
        s.Product_No,
        s.Store,
        MAX(s.Product_Description) AS Product_Description,
        MAX(s.Supplier) AS Supplier,
        MAX(s.Product_Category) AS Product_Category,
        SUM(CAST(s.Qty_Sold AS BIGINT)) AS total_units_sold,
        COUNT(DISTINCT s.Transaction_Date) AS active_sales_days,
        CAST(SUM(CAST(s.Qty_Sold AS FLOAT)) AS FLOAT)
            / NULLIF(COUNT(DISTINCT s.Transaction_Date), 0) AS daily_sales_velocity
    FROM retail_sales_ml_apl AS s
    WHERE s.Is_Return = 0
      AND s.Qty_Sold IS NOT NULL
      AND s.Qty_Sold > 0
    GROUP BY
        s.Product_No,
        s.Store
),
latest_inventory AS (
    SELECT
        i.Product_No,
        i.Store,
        CAST(i.Qty_on_hand AS BIGINT) AS current_stock,
        i.Start_Date,
        i.End_Date,
        ROW_NUMBER() OVER (
            PARTITION BY i.Product_No, i.Store
            ORDER BY i.End_Date DESC, i.Start_Date DESC
        ) AS rn
    FROM retail_inventory_ml_apl AS i
    WHERE i.Qty_on_hand IS NOT NULL
)
SELECT
    li.Product_No,
    li.Store,
    sp.Product_Description,
    sp.Supplier,
    sp.Product_Category,
    ISNULL(sp.total_units_sold, 0) AS total_units_sold,
    ISNULL(sp.active_sales_days, 0) AS active_sales_days,
    ROUND(ISNULL(CAST(sp.daily_sales_velocity AS FLOAT), 0), 2) AS avg_daily_sales,
    li.current_stock,
    li.End_Date AS latest_inventory_end_date,
    CASE
        WHEN li.current_stock > 0 AND ISNULL(sp.daily_sales_velocity, 0) > 0
            THEN ROUND(CAST(li.current_stock AS FLOAT) / CAST(sp.daily_sales_velocity AS FLOAT), 1)
        WHEN li.current_stock <= 0
            THEN 0
        ELSE NULL
    END AS days_of_supply,
    CASE
        WHEN li.current_stock < 0
            THEN 'Negative Stock Anomaly'
        WHEN li.current_stock = 0
            THEN 'Out of Stock'
        WHEN li.current_stock > 0 AND ISNULL(sp.daily_sales_velocity, 0) = 0
            THEN 'Overstock - No Recent Sales'
        WHEN (CAST(li.current_stock AS FLOAT) / NULLIF(sp.daily_sales_velocity, 0)) <= 7
            THEN 'High Stockout Risk (Run Out Soon)'
        WHEN (CAST(li.current_stock AS FLOAT) / NULLIF(sp.daily_sales_velocity, 0)) <= 14
            THEN 'Watchlist (Run Out Soon)'
        WHEN (CAST(li.current_stock AS FLOAT) / NULLIF(sp.daily_sales_velocity, 0)) > 60
            THEN 'Overstock - Too Much Stock'
        ELSE 'Healthy Stock'
    END AS stock_status_group
FROM latest_inventory AS li
LEFT JOIN sales_pace AS sp
    ON li.Product_No = sp.Product_No
   AND li.Store = sp.Store
WHERE li.rn = 1
ORDER BY
    li.current_stock DESC,
    days_of_supply DESC;
