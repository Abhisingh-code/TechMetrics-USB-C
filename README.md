# TechMetrics USB-C Pricing & Ratings

### Dashboard Link

[View both dashboard screenshots](#report-snapshot)

## Problem Statement

Do higher-priced USB-C accessories receive better ratings, and how do advertised discounts vary by price tier?

The analysis covers 910 Amazon India listings across three price tiers.

**Python | Selenium | Beautiful Soup | Pandas | SQLite | Power BI**

### Steps followed

- **Step 1.** Collected listing prices, ratings and review counts using Python and Selenium.

- **Step 2.** Removed duplicate product IDs and checked prices and ratings for missing values.

- **Step 3.** Ran 12 queries to compare brands, discounts, ratings and review volume.

- **Step 4.** Added price tier filters to compare similar products.

**How to check the result**

Compare listing averages across the three tiers. Check the product type before comparing devices because the results include both adapters and hubs.

**SQL for the price tiers**

```sql
SELECT 
    price_tier,
    COUNT(*) AS products,
    ROUND(AVG(current_price), 0) AS avg_price,
    ROUND(AVG(discount_percent), 1) AS avg_discount,
    ROUND(AVG(rating), 2) AS avg_rating
FROM products
GROUP BY price_tier
ORDER BY avg_price;
```

## Report Snapshot

### 1. Brand and Product Analysis

![Price tiers, discounts and ratings across 910 USB-C products](Dashboard-Screenshots/01-brand-and-product-analysis.webp)

### 2. Brand Analysis

![Brand rankings by product count and rating with the most reviewed and most discounted products](Dashboard-Screenshots/02-brand-analysis.webp)

## Insights

### [1] Prices and ratings

Across **910 listings**, budget and premium products both averaged **3.37 stars** despite mean prices of **₹427** and **₹8,825**. Each listing has equal weight regardless of review count.

| Tier | Listings | Mean price | Mean discount | Mean rating |
|---|---:|---:|---:|---:|
| Budget | 299 | ₹427 | 68.53% | 3.37 |
| Value | 136 | ₹1,076 | 58.02% | 3.24 |
| Premium | 475 | ₹8,825 | 38.26% | 3.37 |

### [2] Advertised discounts

The budget tier averaged **68.53%** off the advertised reference price, compared with **38.26%** for premium products. These percentages do not measure historical price changes.

## Project Files

- [`Datasets/`](Datasets/) — Cleaned product listings
- [`notebooks/analysis.ipynb`](notebooks/analysis.ipynb) — Offline SQLite analysis
- [`notebooks/collection.ipynb`](notebooks/collection.ipynb) — Collection methods
- [`analysis.sql`](analysis.sql) — 12 SQL queries
- [`Dashboard-Screenshots/`](Dashboard-Screenshots/) — Two Power BI dashboard screenshots
- [`requirements.txt`](requirements.txt) — Python dependencies

<details>
<summary>Run the analysis offline</summary>

Run `python -m pip install -r requirements.txt` and open `jupyter notebook notebooks/analysis.ipynb`. Run the cells from the notebooks folder. The first cell builds a temporary in-memory SQLite products table from the [cleaned extract](Datasets/amazon_usb_c_hubs_final_cleaned.csv). The [SQL queries](analysis.sql) cover price tiers, brand counts, discounts, ratings and review volume.

The separate [collection notebook](notebooks/collection.ipynb) documents the original Requests and Selenium approaches. The analysis runs offline without repeating collection. Listed discounts compare current prices with advertised reference prices, not historical prices.

</details>

### Author

**Abhishek Singh Janawa**

🔗 [**GitHub Repository**](https://github.com/Abhisingh-code/TechMetrics-USB-C) · [LinkedIn](https://www.linkedin.com/in/abhishek-singh-janawa-6b717415a/)
