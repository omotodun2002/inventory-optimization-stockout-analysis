# inventory-optimization-stockout-analysis
A practical retail supply chain analytics project focused on inventory optimization and stockout analysis. Using SQL and an interactive dashboard, I investigated inventory levels, product performance, store-level inventory distribution, sales demand, potential stockout risks and excess inventory.


Retail Supply Chain Analytics

1. Business Context

A retail business needs visibility into its inventory position and sales demand to understand how stock is distributed across products and stores, identify potential stockout risks, and investigate possible excess inventory.

This project analyses retail inventory and sales records to provide evidence that can support inventory management decisions.

2. Business Questions

The investigation focused on five questions:

1. How much inventory does the retailer hold?
2. Which products hold the highest inventory?
3. Which stores hold the highest inventory?
4. Is customer demand high enough that products might run out of stock?
5. Which products have excess inventory, and which might run out soon?

3. Tools Used

* Microsoft SQL Server (SSMS) – data exploration, querying and analysis.
* Microsoft Power BI – interactive dashboard and visual analysis.

4. Data and Methodology

Two datasets were used:

* Retail Inventory: approximately 284,755 records.
* Retail Sales: approximately 125,752 records.

The analysis involved reviewing the datasets, checking data quality, mapping relevant fields and joining inventory and sales records using product number and store.

Sales and inventory were analysed together to investigate stock distribution and demand.

5. Analysis Deliverables

* SQL queries used to investigate the business questions.
* Power BI dashboard presenting the analytical evidence.
* Inventory and sales comparisons at product and store level.

6. Data Quality Considerations

The dataset join identified 47,859 matching product-store keys and 2,588 unmatched sales keys.

Unmatched records and other data limitations were considered when interpreting the results. Stockout and excess inventory classifications were not assumed without supporting business rules.

7. Project Files

* SQL/ – SQL analysis queries.
* Dashboard/ – Power BI dashboard file, where shared.
* Screenshots/ – dashboard screenshots.

8. Business Value

The analysis provides visibility into inventory distribution, product and store stock levels, and the relationship between available inventory and sales demand. These findings can support further investigation and more informed inventory management decisions.
