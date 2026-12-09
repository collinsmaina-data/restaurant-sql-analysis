# Restaurant Orders SQL Analysis (MySQL)

## Project Overview
An exploratory data analysis of a restaurant's menu offerings and customer order history using **MySQL**. The goal of this project is to evaluate menu pricing, uncover customer ordering patterns, and identify high-value transactions across 12,234 order line items.

## Dataset
* **Source:** Maven Analytics — Restaurant Orders Dataset
* **Tables:**
  * `menu_items`: 32 menu items across 4 categories (American, Asian, Mexican, Italian) with prices.
  * `order_details`: 12,234 item-level order records spanning **January 1, 2023 to March 31, 2023** (5,370 unique orders).

## Project Objectives & Key Findings

### 1. Menu Exploration (`menu_items`)
* **Menu Size & Pricing:** The menu features **32 dishes** ranging from **$5.00** (Edamame) to **$19.95** (Shrimp Scampi).
* **Category Breakdown:** Italian dishes have the highest average price (**$16.75** across 9 items), while American dishes have the lowest (**$10.07** across 6 items).

### 2. Order Volume & Basket Size (`order_details`)
* **Order Volume:** Customers placed **5,370 unique orders** totaling **12,234 items** during Q1 2023.
* **Large Orders:** The largest orders contained **14 items**, with **20 orders** exceeding 12 items.

### 3. Customer Behavior & Revenue Analysis
* **Most Popular Items:** **Hamburger** (622 orders) and **Edamame** (620 orders) led total order volume.
* **Least Popular Items:** **Chicken Tacos** (123 orders) and **Potstickers** (205 orders) saw the lowest demand.
* **Top-Spending Orders:** The single highest-spending order (**Order #440**) totaled **$192.15** across 14 items, heavily driven by Italian dishes.

## Repository Structure
* `create_restaurant_db.sql` — Database schema and full dataset setup script.
* `restaurant_db_data_dictionary.csv` — Column definitions for both tables.
* `analysis_queries.sql` — Complete SQL queries answering Objectives 1, 2, and 3.
* `results.txt` — Formatted ASCII table outputs generated from MySQL CLI.

## How to Run Locally
```bash
mysql -u root < create_restaurant_db.sql
mysql -u root -t < analysis_queries.sql
```

## Actionable Business Recommendations
* **Promote High-Margin Italian Dishes:** Italian entrees drive the largest customer bills (such as Order #440 at $192.15) and carry the highest average price ($16.75). Featuring Italian combo platters or pairing them with popular starters can boost average order value.
* **Bundle Best-Sellers with Low-Demand Items:** Pair top-ordered items like **Hamburgers** (622 orders) and **Edamame** (620 orders) with slower-moving sides like **Potstickers** (205 orders) to increase item discovery without heavy discounting.
* **Review or Refresh Underperforming Menu Items:** **Chicken Tacos** (123 orders) significantly trail the rest of the menu. Consider gathering customer feedback, adjusting the recipe, or replacing the dish to streamline kitchen prep costs.
