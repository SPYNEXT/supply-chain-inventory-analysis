-- KPI summary
SELECT SUM(stock) AS stock_total,
       SUM(demand) AS demand_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data;

-- Performance by warehouse
SELECT warehouse, SUM(stock) AS stock_total,
       SUM(demand) AS demand_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data GROUP BY warehouse ORDER BY average_rate_pct DESC;

-- Monthly trend
SELECT month, SUM(stock) AS stock_total, SUM(demand) AS demand_total
FROM data GROUP BY month ORDER BY month;
