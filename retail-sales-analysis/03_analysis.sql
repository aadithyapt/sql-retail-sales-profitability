CREATE VIEW sales_fact AS
SELECT s.order_id, s.order_date, r.region_name, c.category_name, s.quantity,
       ROUND(s.quantity * s.unit_price * (1 - s.discount_rate), 2) AS net_revenue,
       ROUND(s.quantity * s.unit_cost, 2) AS cost
FROM sales s JOIN regions r ON s.region_id = r.region_id
JOIN categories c ON s.category_id = c.category_id;

-- kpis
SELECT COUNT(*) AS orders, SUM(quantity) AS units, ROUND(SUM(net_revenue),2) AS revenue,
 ROUND(SUM(net_revenue-cost),2) AS profit,
 ROUND(SUM(net_revenue-cost)/NULLIF(SUM(net_revenue),0),4) AS margin
 FROM sales_fact;

-- monthly
WITH monthly AS (SELECT SUBSTR(order_date,1,7) AS month, ROUND(SUM(net_revenue),2) AS revenue,
 ROUND(SUM(net_revenue-cost),2) AS profit FROM sales_fact GROUP BY SUBSTR(order_date,1,7))
 SELECT month,revenue,profit,LAG(revenue) OVER(ORDER BY month) AS prior_revenue,
 ROUND((revenue-LAG(revenue) OVER(ORDER BY month))/NULLIF(LAG(revenue) OVER(ORDER BY month),0),4) AS mom_growth
 FROM monthly ORDER BY month;

-- regional
SELECT region_name, ROUND(SUM(net_revenue),2) AS revenue,
 ROUND(SUM(net_revenue-cost),2) AS profit,
 ROUND(SUM(net_revenue-cost)/NULLIF(SUM(net_revenue),0),4) AS margin
 FROM sales_fact GROUP BY region_name ORDER BY revenue DESC;

-- category_rank
WITH totals AS (SELECT region_name,category_name,ROUND(SUM(net_revenue),2) AS revenue
 FROM sales_fact GROUP BY region_name,category_name)
 SELECT region_name,category_name,revenue,DENSE_RANK() OVER(PARTITION BY region_name ORDER BY revenue DESC) AS region_rank
 FROM totals ORDER BY region_name,region_rank,category_name;

-- category
SELECT category_name,ROUND(SUM(net_revenue),2) AS revenue,ROUND(SUM(net_revenue-cost),2) AS profit
 FROM sales_fact GROUP BY category_name ORDER BY revenue DESC;
