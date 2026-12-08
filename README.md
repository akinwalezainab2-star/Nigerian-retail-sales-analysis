# Nigeria Retail Sales Analysis

![Dashboard](dashboard.png)

**Headline:** Nigerian retail shops sold ₦353.5M in 2024 at a 22.6% profit margin. Sales peak in December, Rice 50Kg Bag is the most profitable product in every state, and about 1 in 4 sales ran into a stockout.

## Business problem

A retail owner wants to know where the money comes from and where stock runs out. This project analyses 10,000 retail transactions to show which states, products and business types earn the most, when sales peak, and how often stock runs out, so the owner can plan stock and spending.

## Business questions

1. What are the total sales and total profit?
2. Which product categories sell the most units?
3. How do profit and profit margin compare across business types?
4. What do stock levels and stockouts look like?
5. Which month has the highest sales?
6. How do sales and profit compare across states?
7. Which products perform best in each state?
8. Which products earn the most profit?
9. What are the profit margins by product and business type?

## Data

- **Source:** Kaggle (Nigerian retail sales dataset)
- **Size:** 10,000 transactions from 1 January to 31 December 2024
- **Coverage:** 9 states, 10 cities, 3 business types (Supermarket, Grocery Shop, Provision Store), 6 product categories and 20 products
- **Key fields:** Transaction_ID, Date, City, State, Business_Type, Product_Category, Product_Name, Quantity_Sold, Unit_Price_NGN, Total_Sales_NGN, Cost_of_Goods_NGN, Profit_NGN, Stock_On_Hand and Was_Stockout (1 = the item ran out, 0 = it did not)

## Tools

| Tool | Use |
| --- | --- |
| Microsoft Excel | Inspect, explore, clean and prepare the dataset, and cross-check results with PivotTables |
| Microsoft SQL Server | Query the dataset, aggregate results and answer the business questions |
| Power BI | Build the interactive dashboard |

## Data cleaning and preparation

I inspected the dataset to understand the business questions, then checked it for inconsistencies and duplicates. I made sure each city sits under the correct state, set every column to the right data type, and saved the cleaned file for import into SQL Server. The cleaned dataset has 10,000 rows with no empty cells and no duplicate rows, and `Total_Sales_NGN` equals `Quantity_Sold × Unit_Price_NGN` on every row.

## SQL analysis

I created a database called `NIGERIA_SALES_data`, imported the cleaned data and wrote queries to answer each business question. All the queries are in [nigeria_sales_data.sql](nigeria_sales_data.sql).

## Dashboard

I built a one-page Power BI dashboard with sales, profit, margin and transaction totals, filters for business type, product category and state, and charts for monthly sales, sales by state, sales by product, profit by business type, margin by business type and stockouts by product category.

[Download the Power BI file](nigerian%20retail%20sales%20powerbi.pbix) | [View the PDF report](nigerian_retail_sales_REPORT_2.pdf)

## Findings

### 1. Total sales and total profit

Sales were **₦353,490,917** and profit was **₦79,883,700**, a margin of **22.6%**. For every ₦100 sold, about ₦22.60 is profit.

### 2. Units sold by category

| Category | Units sold |
| --- | --- |
| Household | 18,693 |
| Drinks | 15,068 |
| Beverages | 13,865 |
| Snacks | 12,505 |
| Noodles | 11,178 |
| Staples | 5,779 |

Household items sell the most units. Staples sell the fewest, but each unit is a large bag (such as 50Kg of rice, beans or garri), so staples earn far more per sale (see finding 8).

### 3. Profit by business type

| Business type | Sales | Profit | Margin |
| --- | --- | --- | --- |
| Supermarket | ₦169.9M | ₦38.7M | 22.8% |
| Grocery Shop | ₦123.3M | ₦27.7M | 22.5% |
| Provision Store | ₦60.3M | ₦13.5M | 22.3% |

Supermarkets earn the most profit, but all three business types have almost the same margin. **Supermarkets win on volume, not on price.**

### 4. Stock levels and stockouts

2,615 of the 10,000 sales (26.2%) were flagged as stockouts.

| Business type | Units on hand | Stockouts | Share of its sales |
| --- | --- | --- | --- |
| Supermarket | 51,512 | 1,084 | 27.4% |
| Grocery Shop | 36,008 | 906 | 25.9% |
| Provision Store | 18,126 | 625 | 24.5% |

| Category | Stockouts | Share of its sales |
| --- | --- | --- |
| Beverages | 654 | 26.6% |
| Household | 559 | 27.8% |
| Drinks | 438 | 29.3% |
| Staples | 371 | 18.4% |
| Snacks | 300 | 30.0% |
| Noodles | 293 | 28.8% |

Supermarkets hold the most stock and record the most stockouts, partly because they make the most sales. About 1 in 4 sales ran into a stockout in every business type. Snacks run out most often (30.0% of their sales) and Staples least often (18.4%). Beverages have the most stockouts by count only because they have the most sales.

### 5. Sales by month

**December was the strongest month at ₦35.3M, 24% above November.** April was second at ₦32.8M and February was the weakest at ₦26.4M. Shops should stock up on fast sellers before the festive season.

### 6. Sales and profit by state (top 5 by sales)

| State | Sales | Profit |
| --- | --- | --- |
| Delta | ₦65.9M | ₦14.8M |
| FCT | ₦46.5M | ₦10.5M |
| Oyo | ₦42.5M | ₦9.7M |
| Anambra | ₦37.7M | ₦8.4M |
| Rivers | ₦36.7M | ₦8.3M |

Delta leads, but it is the only state with two cities in the data (Asaba and Warri). Compared city by city, **Abuja (₦46.5M) is the top single city**. Margins are almost the same in every state, between 22.3% and 22.9%.

### 7. Best product in each state

**Rice 50Kg Bag is the most profitable product in all 9 states**, from ₦2.9M in Delta to ₦1.1M in Abia. It is the clearest stocking priority everywhere.

### 8. Most profitable products (top 5)

| Product | Total profit |
| --- | --- |
| Rice 50Kg Bag | ₦15.7M |
| Beans 50Kg Bag | ₦9.1M |
| Garri 50Kg Bag | ₦8.6M |
| Indomie Noodles Carton | ₦6.3M |
| Semovita 10Kg | ₦6.0M |

Rice earns about 1.7 times the profit of the next product, and it also leads in sales at about ₦69M. Four of the top five products are staples.

### 9. Profit margins by product and business type

Margins by business type are in finding 3. By product, margins range from 22.1% (Dettol Soap 110G) to 23.0% (Peak Milk Powder 400G). Products earn different amounts of profit because they sell different amounts, not because they are priced differently.

## Recommendations

1. **Stock up before December** on fast sellers such as Rice 50Kg Bag.
2. **Review reorder levels,** especially for Snacks and Drinks, which run out most often.
3. **Compare cities, not only states,** before deciding where to expand. Abuja is the strongest single city.

## Limitations

- The data covers one year (2024), so seasonal patterns need more years to confirm.
- Stock is recorded at the time of each sale, so it shows stock at that moment and not daily inventory.
- The dataset is from Kaggle and may be simulated rather than real shop records.

## Project files

| File | What it is |
| --- | --- |
| [nigeria_sales_data.sql](nigeria_sales_data.sql) | SQL queries |
| [nigerian_retail_sales_dataset.csv](nigerian_retail_sales_dataset.csv) | The cleaned dataset (CSV) |
| [nigerian_retail_sales_dataset.xlsx](nigerian_retail_sales_dataset.xlsx) | Excel workbook with PivotTables |
| [nigerian retail sales powerbi.pbix](nigerian%20retail%20sales%20powerbi.pbix) | Power BI dashboard file |
| [nigerian_retail_sales_REPORT_2.pdf](nigerian_retail_sales_REPORT_2.pdf) | PDF copy of the dashboard |
| [dashboard.png](dashboard.png) | Dashboard picture |

## About me

I am a pharmacology graduate moving into data analysis, building my skills in SQL, Excel and Power BI. This is the first of three portfolio projects I am sharing.
