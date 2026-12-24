# 🔌 TechMetrics USB-C Pricing & Ratings | Python & Power BI

I compared **pricing, advertised discounts and ratings** across Amazon India listings to see whether more expensive USB-C accessories received better reviews.

### 📊 Project Overview

- **910 listings** across **3 price tiers**
- **299 budget** | **136 value** | **475 premium** listings
- **3.37 stars** on average for both budget and premium listings

### 🛠️ Tools & Skills

**Python | Selenium | Beautiful Soup | Pandas | SQLite | Power BI**

### 🔧 Key Work Performed

- **Data collection** — Collected listing prices, ratings and review counts using Python and Selenium.
- **Data cleaning** — Removed duplicate product IDs and checked prices and ratings for missing values.
- **SQL analysis** — Ran 12 queries to compare brands, discounts, ratings and review volume.
- **Dashboard design** — Added price tier filters to compare similar products.

### 📌 Dashboard Pages

- **Brand Analysis**
- [**Product Details**](Dashboard-Screenshots/dashboard.jpg)
- **Brand & Product Analysis**

### 📂 Project Files

- [`Datasets/`](Datasets/) — Cleaned product listings
- [`notebooks/analysis.ipynb`](notebooks/analysis.ipynb) — Offline SQLite analysis
- [`notebooks/collection.ipynb`](notebooks/collection.ipynb) — Collection methods
- [`analysis.sql`](analysis.sql) — 12 SQL queries
- [`Dashboard-Screenshots/`](Dashboard-Screenshots/) — Dashboard preview
- [`requirements.txt`](requirements.txt) — Python dependencies

### 💡 Price Tier Comparison

| Tier | Listings | Mean price | Mean discount | Mean rating |
|---|---:|---:|---:|---:|
| Budget | 299 | ₹427 | 68.53% | 3.37 |
| Value | 136 | ₹1,076 | 58.02% | 3.24 |
| Premium | 475 | ₹8,825 | 38.26% | 3.37 |

Budget and premium listings had nearly identical average ratings despite a large price difference. These are unweighted listing averages. Search results include adapters as well as hubs, so a buying comparison should first match port count, power delivery and device compatibility.

<details>
<summary>View dashboard preview</summary>

![Power BI report filtered to the Value tier](Dashboard-Screenshots/dashboard.jpg)

</details>

<details>
<summary>Run the analysis offline</summary>

Run `python -m pip install -r requirements.txt` and open `jupyter notebook notebooks/analysis.ipynb`. Run the cells from the notebooks folder. The first cell builds a temporary in-memory SQLite products table from the [cleaned extract](Datasets/amazon_usb_c_hubs_final_cleaned.csv). The [SQL queries](analysis.sql) cover price tiers, brand counts, discounts, ratings and review volume.

The separate [collection notebook](notebooks/collection.ipynb) documents the original Requests and Selenium approaches. The analysis runs offline without repeating collection. Listed discounts compare current prices with advertised reference prices, not historical prices.

</details>

### 👤 Author

**Abhishek Singh Janawa**

🔗 [**GitHub Repository**](https://github.com/Abhisingh-code/TechMetrics-USB-C) · [LinkedIn](https://www.linkedin.com/in/abhishek-singh-janawa-6b717415a/)
