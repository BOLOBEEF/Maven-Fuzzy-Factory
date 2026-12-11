# Maven Fuzzy Factory Data Analysis

End-to-end analysis of an online retailer's traffic, orders, products and refunds: data cleaning, SQL modeling, and a 4-page Power BI dashboard.

---

## Project Name

Maven Fuzzy Factory Data Analysis (Professional Data Analyst Track)

---

## Project Idea

This project analyzes the Maven Fuzzy Factory dataset, which represents an online retailer's website traffic, orders, products and refunds. Working as a team, we explore the data end to end: cleaning and validating it, modeling it in a database, analyzing performance, and presenting insights that support business decisions.

The dataset has six related tables linked by keys such as `order_id`, `website_session_id`, `user_id` and `product_id`:

| Table | Rows | Description |
|---|---|---|
| `orders` | 32,313 | One row per order, with item count, total price and cost of goods sold |
| `order_items` | 40,025 | One row per item in an order, with price, cost and a primary-item flag |
| `order_item_refunds` | 1,731 | Refunds issued against individual order items |
| `products` | 4 | Product catalog with names and launch dates |
| `website_sessions` | 472,871 | Website visits with traffic source, campaign, device type and repeat-visit flag |
| `website_pageviews` | 1,188,124 | Individual page views within each session, by URL path |

### Objectives

- **Prepare the data:** check quality, handle missing or inconsistent values, confirm table relationships.
- **Analyze sales:** revenue, COGS, margin, order volume and product performance over time.
- **Understand traffic and conversion:** compare sources, campaigns and devices; measure session-to-order conversion.
- **Review refunds:** refund patterns by product and their effect on profitability.
- **Communicate insights:** clear visuals and business recommendations.

---

## Team Members

| # | Name |
|---|---|
| 1 | Stephano Ashraf (Team Leader) |
| 2 | Osama Mohammed |
| 3 | Eyad Yasser |
| 4 | Ibrahim Mohamed |
| 5 | Taha Ahmed |
| 6 | Peter Ihab |

---

## Work Plan

Roughly one step per day:

1. Data cleaning and validation
2. Load into SQL and model the database
3. Build the Power BI report (4 pages)
4. Styling
5. Testing
6. Final check (whole team)

---

## Roles & Responsibilities

| Team Member | Responsibility |
|---|---|
| Peter Ihab | Data cleaning and validation; report styling |
| Stephano Ashraf | SQL import and database modeling; testing |
| Osama Mohammed | Power BI page: Sales Overview |
| Ibrahim Mohamed | Power BI page: Website Marketing |
| Taha Ahmed | Power BI page: Customer Behaviour |
| Eyad Yasser | Power BI page: Funnel & Landing Page Experiments |
| All team | Final check |

---

## KPIs

- Revenue, Profit and Profit Margin
- Order volume and average order value
- Sessions and session-to-order conversion rate (by traffic source, campaign and device)
- Repeat-visit rate, Bounce Rate
- Funnel drop-off and landing page conversion
- Refund rate and Paid traffic share
- Buyers and Repeat Buyer rate
- Multi-item order rate, pages per session

---

## Instructor

Mahmoud Emad

---

## Project Files

All project files are available in this repository:
https://github.com/BOLOBEEF/Maven-Fuzzy-Factory
Presentation & Project description:
https://drive.google.com/drive/folders/1hJbXSHNO6e4xxm64pDs9psAlltv7n7ht?usp=sharing

| File | Description | Link |
|---|---|---|
| `Maven_Fuzzy_Factory.pbix` | Power BI report (4 pages) | [Open](https://github.com/BOLOBEEF/Maven-Fuzzy-Factory/blob/main/Maven_Fuzzy_Factory.pbix) |
| `maven_fuzzy_factory_data_dictionary.csv` | Data dictionary | [Open](https://github.com/BOLOBEEF/Maven-Fuzzy-Factory/blob/main/maven_fuzzy_factory_data_dictionary.csv) |
| `Cleaning.ipynb` | Data cleaning and validation notebook | [Open](https://github.com/BOLOBEEF/Maven-Fuzzy-Factory/blob/main/Cleaning.ipynb) |
| `MavenFuzzyFactory.sql` | SQL import and database modeling script | [Open](https://github.com/BOLOBEEF/Maven-Fuzzy-Factory/blob/main/MavenFuzzyFactory.sql) |
