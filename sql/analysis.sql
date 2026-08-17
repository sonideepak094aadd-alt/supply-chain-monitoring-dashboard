-- SLA adherence by warehouse
WITH warehouse_sla AS (
    SELECT warehouse,
           COUNT(*) AS total_orders,
           SUM(CASE WHEN delivery_tat_hours <= sla_hours THEN 1 ELSE 0 END) AS sla_met
    FROM orders
    GROUP BY warehouse
)
SELECT warehouse,
       ROUND(sla_met*100.0/total_orders,2) AS sla_percentage
FROM warehouse_sla;

-- Top delayed carriers
SELECT carrier,
       COUNT(*) AS delayed_orders
FROM orders
WHERE delivery_tat_hours > sla_hours
GROUP BY carrier
ORDER BY delayed_orders DESC;

-- Average delivery TAT by region
SELECT region,
       ROUND(AVG(delivery_tat_hours),1) AS avg_tat
FROM orders
GROUP BY region;

-- Monthly throughput
SELECT strftime('%Y-%m', order_date) AS month,
       COUNT(*) AS orders
FROM orders
GROUP BY month
ORDER BY month;

-- Rank warehouses by SLA
WITH perf AS (
 SELECT warehouse,
        AVG(CASE WHEN delivery_tat_hours<=sla_hours THEN 1.0 ELSE 0 END) AS sla_rate
 FROM orders GROUP BY warehouse
)
SELECT warehouse,
       ROUND(sla_rate*100,2) AS sla_pct,
       RANK() OVER(ORDER BY sla_rate DESC) AS warehouse_rank
FROM perf;
