# TechMetrics | USB-C accessory pricing and ratings

Do premium listings have higher customer ratings? I grouped 910 Amazon India search results by price tier and compared listed discounts, ratings and review counts in SQLite and Power BI.

![Power BI dashboard filtered to the Value tier](dashboard.jpg)

| Tier | Listings | Mean price | Mean discount | Mean rating |
|---|---:|---:|---:|---:|
| Budget | 299 | ₹427 | 68.53% | 3.37 |
| Value | 136 | ₹1,076 | 58.02% | 3.24 |
| Premium | 475 | ₹8,825 | 38.26% | 3.37 |

Budget and premium listings had nearly identical average ratings despite a large price difference. These are unweighted listing averages. Search results include adapters as well as hubs, so a buying comparison should first match port count, power delivery and device compatibility.

## Reproduce the analysis

Run `python -m pip install -r requirements.txt` and open `jupyter notebook notebooks/analysis.ipynb`. Run the cells from the notebooks folder. The first cell builds a local SQLite products table from the [cleaned extract](data/amazon_usb_c_hubs_final_cleaned.csv). The [SQL queries](analysis.sql) cover price tiers, brand counts, discounts, ratings and review volume.

The separate [collection notebook](notebooks/collection.ipynb) documents the original Requests and Selenium approaches. The analysis runs offline without repeating collection. Listed discounts compare current prices with advertised reference prices, not historical prices.
