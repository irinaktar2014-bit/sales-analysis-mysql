SELECT COUNT(*) AS total_orders
FROM samplesuperstore;

DESCRIBE samplesuperstore;

SELECT DISTINCT category
FROM samplesuperstore;

SELECT DISTINCT Region
FROM samplesuperstore;

SELECT Category,
	   ROUND(SUM(Sales), 2) AS total_sales
FROM samplesuperstore
GROUP BY Category
ORDER BY total_sales DESC;

SELECT Category,
       ROUND(SUM(Profit), 2) AS total_profit
FROM samplesuperstore
GROUP BY Category
ORDER BY total_profit DESC;

SELECT COUNT(*) AS loss_orders
FROM samplesuperstore
WHERE Profit < 0;

SELECT Region,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit),2) AS total_profit
FROM samplesuperstore
GROUP BY Region
ORDER BY total_profit DESC;    

SELECT State,
       ROUND(SUM(Profit), 2) AS total_profit
FROM samplesuperstore
WHERE State IS NOT NULL
GROUP BY State
ORDER BY total_profit DESC
LIMIT 5;

SELECT Category,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM samplesuperstore
GROUP BY Category
ORDER BY total_profit DESC;

SELECT Discount,
       COUNT(*) AS total_orders,
       ROUND(SUM(Profit), 2) AS total_profits
FROM samplesuperstore
GROUP BY Discount
ORDER BY Discount;       
