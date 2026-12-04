# Food Unity: Multi-Branch Restaurant Operational & Revenue Analytics

## Problem Statement
Operational inefficiencies and inconsistent revenue performance across 3 regional branches—despite identical capital investments and standardized menu pricing—created a need for data-driven visibility into sales trends, channel performance, and food wastage patterns.

## Project Overview & Context
* **Domain:** Multi-branch restaurant POS operations and revenue analytics across 3 branches (Visakhapatnam, Araku Valley, and Vijayawada) over a 1-year operational window (Dec 2024 – Dec 2025).
* **Dataset Scale:** 130K+ transaction records across 60K+ orders and 7 relational tables (`branches_master`, `menu_master`, `calendar_master`, `customers`, `orders_header`, `order_details`, `food_wastage`), generated as a realistic multi-table synthetic POS dataset.

## Tech Stack
* **Data Cleaning & Preprocessing:** Python (Pandas, NumPy, SQLAlchemy, PyMySQL)
* **Database & Analytics:** MySQL / MySQL Workbench (JOINs, CTEs, Window Functions, Subqueries)
* **Visualization & BI:** Power BI, Microsoft Excel

## Key Metrics & Insights
* **Top Branch:** **Visakhapatnam** led revenue performance at **₹32.89M**.
* **Customer Retention:** Segmented **7,393 unique active customers**, uncovering a **~94.7% repeat customer rate** (6,629 repeat vs. 366 one-time buyers).
* **Fulfillment & Wastage:** Tracked a **96.9% order completion rate** across Dine-In (44.04%) and Online channels, while keeping food wastage under **1.3% of total revenue**.
* **BI & Recommendations:** Built **7 interactive Power BI dashboards** with dynamic slicers and KPI cards to deliver **5 actionable business recommendations** across branch operations, menu optimization, and cost reduction.
