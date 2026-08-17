# Supply Chain Monitoring Dashboard

An end-to-end analytics project built using **Python, SQL, and Power BI** to monitor B2B and B2C supply chain operations.

## Overview

This project simulates 10,000+ customer orders across multiple warehouses, carriers, regions, and product categories. It analyzes SLA adherence, delivery turnaround time, warehouse throughput, and operational bottlenecks using SQL and visualizes KPIs through an interactive Power BI dashboard.

## Tech Stack

- Python (Pandas)
- SQL (CTEs, Window Functions)
- Power BI
- CSV Dataset

## Dashboard Preview

![Dashboard](assets/dashboard.png)

## Key KPIs

- Total Orders
- SLA Adherence %
- Average Delivery TAT
- Delayed Orders
- Carrier Performance
- Warehouse Performance

## Project Structure

```text
data/
python/
sql/
powerbi/
assets/
README.md
```

## SQL Analysis

The `analysis.sql` file includes:

- SLA adherence by warehouse
- Carrier performance analysis
- Region-wise throughput
- Product category insights
- Monthly order trends
- Warehouse ranking using `RANK()`
- Top delayed orders
