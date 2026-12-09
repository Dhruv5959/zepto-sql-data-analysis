# Zepto — Quick Commerce Inventory & Pricing Analysis

A SQL-based data analytics project examining product availability, pricing, discounts and inventory retail value in a quick-commerce business, with a cross-functional category risk analysis to support management decisions.

## Table of Contents

- [Overview](#overview)
- [Business Question](#business-question)
- [Dataset](#dataset)
- [Tools & Technologies](#tools--technologies)
- [Methodology](#methodology)
- [Business Analysis](#business-analysis)
- [Key Findings](#key-findings)
- [Cross-Functional Analysis](#cross-functional-analysis)
- [Business Recommendations](#business-recommendations)
- [Data Limitations](#data-limitations)
- [Project Structure](#project-structure)
- [How to Run](#how-to-run)
- [Visualizations](#visualizations)
- [Author](#author)

## Overview

This independent portfolio project analyzes 3,727 cleaned product listing records across 14 category labels from a Zepto quick-commerce inventory dataset using MySQL.

The analysis investigates stock availability, pricing, discount strategies, product weight and the retail value of reported available stock.

The objective is to translate SQL results into actionable business insights that support decision-making across inventory, marketing, pricing, operations, finance and category management teams.

## Business Question

How can a quick-commerce retailer use product listing, pricing and inventory data to identify availability risks, evaluate discount strategies and prioritize cross-departmental investigation?

## Dataset

**Source:** [Zepto Inventory Dataset (Kaggle)](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset)

**Coverage:**

- 3,728 imported records before cleaning
- 3,727 records after cleaning
- 14 product category labels
- 9 original columns
- Product listing and inventory snapshot

### Data Dictionary

| Column | Description |
|---|---|
| `category` | Product category |
| `name` | Product name |
| `mrp` | Maximum retail price |
| `discountPercent` | Recorded discount percentage |
| `availableQuantity` | Reported available stock units |
| `discountedSellingPrice` | Selling price after discount |
| `weightInGms` | Product weight in grams |
| `outOfStock` | Product availability status |
| `quantity` | Additional quantity field; exact business definition unverified |

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data storage, cleaning and business analysis |
| MySQL Workbench | Data import, query execution and validation |
| VS Code | SQL scripts and project documentation |
| Git & GitHub | Version control and portfolio publishing |
| PDF | Business analysis summary and visual reporting |

## Methodology

```
Raw Dataset (CSV)
        ↓
MySQL Database
        ↓
Data Exploration
        ↓
Data Quality Assessment
        ↓
Data Cleaning & Standardization
        ↓
Business Analysis
        ↓
Cross-Functional Risk Analysis
        ↓
Business Insights & Recommendations
        ↓
Visualization & Reporting
```

### Data Exploration

- Verified the database structure and imported record count.
- Inspected sample records and product categories.
- Analyzed category-wise product distribution.
- Investigated missing values and repeated product names.
- Examined stock availability.
- Identified numerical ranges and potential anomalies in pricing, discounts, stock quantities and product weights.

### Data Cleaning

- Identified and excluded records containing zero MRP or zero selling prices under the project's pricing-validity rule.
- Standardized monetary values by converting paise into Indian rupees.
- Investigated products with selling prices higher than their MRP.
- Examined products with zero weight.
- Checked consistency between stock availability and available quantity.
- Identified potentially duplicate records.
- Retained repeated product listings where duplication could not be conclusively established.
- Reduced the dataset from 3,728 to 3,727 records, representing approximately 0.027% of the imported data.

## Business Analysis

The project addresses ten analytical questions across multiple business functions.

| No. | Business Question | Business Area |
|---|---|---|
| Q1 | Which ten products offer the highest discount percentages? | Marketing & Pricing |
| Q2 | Which products with an MRP above ₹300 are out of stock? | Inventory Management |
| Q3 | What is the retail value of reported available inventory for each category? | Inventory & Finance |
| Q4 | Which products have an MRP above ₹500 and a discount below 10%? | Pricing Strategy |
| Q5 | Which five categories offer the highest average discounts? | Promotional Analysis |
| Q6 | What is the price per gram for products weighing at least 100g? | Customer Value |
| Q7 | How can products be segmented based on their weight? | Operations |
| Q8 | What is the estimated inventory weight per category? | Inventory & Operations |
| Q9 | What percentage of product listings are out of stock? | Inventory Management |
| Q10 | Which categories show potential promotional and inventory risks alongside pricing and stock metrics? | Cross-Functional Management |

## Key Findings

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Total analyzed listings | 3,727 |
| Product category labels | 14 |
| In-stock listings | 3,274 |
| Out-of-stock listings | 453 |
| Product availability rate | 87.85% |
| Overall stockout rate | 12.15% |
| Maximum recorded discount | 51% |
| Heavily discounted out-of-stock listings | 21 |

### Inventory & Product Availability

- Approximately **12.15% of product listings were out of stock**, indicating a potential product availability risk.
- **Biscuits recorded the highest category-level stockout rate of 28.57%.**
- Dairy, Bread & Batter and Beverages each recorded a stockout rate of 21.71%, followed by Meats, Fish & Eggs at 19.05%.
- Four distinct high-priced product-name and MRP combinations above ₹300 were unavailable, including Patanjali Cow's Ghee and Aashirvaad Atta With Multigrains.
- These categories and products represent potential areas for replenishment investigation.

### Pricing & Discount Analysis

- The highest recorded product discount was **51%**, observed among Dukes Waffy Wafers.
- All ten highest-discount product combinations offered discounts between 50% and 51%.
- Fruits & Vegetables recorded the highest average discount of **15.46%**, followed by Meats, Fish & Eggs at **11.03%**.
- Packaged Food, Ice Cream & Desserts and Chocolates & Candies each recorded an average discount of 8.32%.
- Several premium-priced cooking oil products offered discounts below 10%.
- Saffola Gold was listed at an MRP of ₹1,240 with no recorded discount.

### Inventory Retail Value

- Cooking Essentials and Munchies each recorded a reported inventory retail value of **₹3,37,131**.
- Both categories also recorded an estimated inventory weight of 1,404.33 kg.
- Identical category-level metrics suggest potential cross-category overlap or data collection inconsistencies requiring further investigation.

Inventory retail value represents the potential selling value of reported available stock, not actual revenue or profit.

### Customer Value Analysis

Unit pricing was used to compare products across different packaging sizes.

For example, the dataset contained onion listings priced at:

| Pack Size | Selling Price | Price per 100g |
|---|---:|---:|
| 1 kg | ₹21 | ₹2.10 |
| 3 kg | ₹57 | ₹1.90 |

The larger pack offers a lower unit price despite having a higher total selling price.

This demonstrates why discount percentage alone is insufficient to determine the best value for customers.

## Cross-Functional Analysis

### Category Performance & Risk Analysis

The flagship analysis combines multiple business metrics into a consolidated category-level scorecard.

Rather than analyzing inventory, pricing and discounts independently, the analysis investigates potential gaps between product availability and promotional strategies.

**Metrics included:**

- Total product listings
- Reported available stock
- Average selling price
- Average discount percentage
- Stockout rate
- Heavily discounted out-of-stock listings
- Inventory retail value

### Selected Category Results

| Category | Total Listings | Avg. Discount | Stockout Rate | Heavily Discounted Stockouts |
|---|---:|---:|---:|---:|
| Biscuits | 147 | 8.24% | 28.57% | 3 |
| Dairy, Bread & Batter | 129 | 7.16% | 21.71% | 2 |
| Beverages | 129 | 7.16% | 21.71% | 2 |
| Meats, Fish & Eggs | 63 | 11.03% | 19.05% | 0 |
| Health & Hygiene | 97 | 8.05% | 13.40% | 1 |
| Cooking Essentials | 512 | 7.18% | 12.50% | 2 |
| Packaged Food | 388 | 8.32% | 11.60% | 3 |

### Business Insight

Biscuits emerged as a candidate for inventory investigation, combining the highest observed stockout rate with heavily discounted unavailable listings.

Across the dataset, 21 listings offering discounts of at least 20% were simultaneously out of stock.

This highlights a potential opportunity to improve coordination between promotional strategies and inventory planning.

The analysis identifies possible business risks rather than establishing that discounts caused stockouts.

## Business Recommendations

| Department | Recommendation |
|---|---|
| Inventory Management | Investigate high-stockout categories using historical demand, supplier availability and replenishment data. |
| Marketing | Coordinate promotional campaigns with product availability to reduce the risk of promoting unavailable products. |
| Pricing | Evaluate premium-priced, low-discount products using sales performance, competitor pricing and profit margins. |
| Operations | Validate available quantities and product weights before using them for warehouse and replenishment planning. |
| Finance | Combine inventory retail value with purchase costs and actual sales data to evaluate financial performance. |
| Category Management | Investigate repeated product listings and identical category metrics before making assortment decisions. |
| Senior Management | Use the consolidated category scorecard to coordinate investigations across business departments. |

## Data Limitations

- The dataset represents a product listing snapshot rather than historical sales transactions.
- Actual revenue, profitability, customer retention, demand and delivery performance cannot be calculated from the available data.
- Inventory retail value represents the potential selling value of reported stock, not realized revenue or accounting inventory value.
- Reported available quantities may not represent complete physical warehouse inventory.
- Several categories contain identical aggregated metrics, suggesting possible category overlap or data collection artifacts.
- Original SKU identifiers, store identifiers and collection timestamps are unavailable, limiting duplicate investigation.
- The expected source record count of approximately 3,732 has not been reconciled with the observed imported count of 3,728.
- The discount threshold of 20% and other pricing and weight thresholds are analyst-defined, not official Zepto business rules.
- Observed relationships between discounts and stock availability do not establish causation.

## Project Structure

```
zepto-sql-data-analysis/
│
├── datasets/
│   └── Source CSV (local)
│
├── sql/
│   └── analysis.sql
│
├── documentation/
│   └── Zepto_SQL_Analysis_Summary.pdf
│
├── README.md
└── .gitignore
```

## How to Run

1. Clone the repository.

```bash
git clone https://github.com/Dhruv5959/zepto-sql-data-analysis.git
```

2. Move into the project directory.

```bash
cd zepto-sql-data-analysis
```

3. Download the source dataset from Kaggle.

4. Open `sql/analysis.sql` in MySQL Workbench.

5. Execute the database and table creation queries.

6. Import the CSV into the `zepto_raw` table using the Table Data Import Wizard.

7. Execute the data exploration, data cleaning and business analysis queries in sequence.

**Important:** The currency conversion operation should only be executed once on freshly imported data. Running it repeatedly will produce incorrect prices. Preserve the original CSV to reproduce the analysis.

## Visualizations

The project includes a two-page business analysis report containing:

- Executive KPI summary
- Product availability distribution
- Category-wise stockout rate analysis
- Average discount analysis
- Inventory retail value analysis
- Cross-functional category risk scorecard
- Department-wise business recommendations

**[View the Business Analysis Summary (PDF)](documentation/Zepto_SQL_Analysis_Summary.pdf)**

## Author

**Dhruv Patel**

GitHub: [github.com/Dhruv5959](https://github.com/Dhruv5959)

LinkedIn: [linkedin.com/in/dhruv-patel-7b194a318](https://www.linkedin.com/in/dhruv-patel-7b194a318)

## Acknowledgment

This project was inspired by [Amlan Mohanty's Zepto SQL Data Analysis Tutorial](https://youtu.be/x8dfQkKTyP0), with an independent MySQL implementation, additional business questions and cross-functional analytical investigation.

This is an independent educational portfolio project and not an official internal Zepto business report.

⭐ If you found this project useful, consider giving it a star.
