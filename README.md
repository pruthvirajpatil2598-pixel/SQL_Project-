**Zepto SQL Database Analysis Project**
** **Project Overview****

This project focuses on exploring and analyzing product-level data from Zepto, a fast-grocery delivery company.
Using SQL, I performed data cleaning, data exploration, and business insights analysis on the product dataset.

The goal was to understand:
Product availability
Discounts & pricing patterns
Inventory performance
Revenue generation
Category-wise trends

**Tools & Technologies**
SQL (PostgreSQL )
Database Tool: (pgAdmin)

**SQL Tasks Performed**
1️) **Data Cleaning**

Removed products with invalid MRP values (MRP = 0)
Converted paise to rupees

2️) **Data Exploration**

Counted total products
Extracted unique product categories
Identified duplicate product names
Products in stock vs out-of-stock
Products with high MRP & out-of-stock

3️) **Business Insights**

Top 10 products by discount %
Category-wise revenue estimation
Price per gram (value for money)
Weight-based product grouping (Low / Medium / Bulk)
Total inventory weight per category

**Key Insights Generated**
Some product names appeared multiple times, indicating duplication in inventory systems.
Several high-MRP items were out of stock — potential supply issue.
 Categories generated higher revenue due to high selling price + high available quantity.
Discount % variation gave insights into pricing strategy.
Price-per-gram analysis helped identify best-value products for customers.
