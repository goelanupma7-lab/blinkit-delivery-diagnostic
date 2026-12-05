SELECT COUNT(*) AS total_stores

FROM dark_stores;



SELECT COUNT(*) AS total_hour_bands

FROM hour_bands;



SELECT COUNT(*) AS total_orders

FROM orders;



SELECT status, COUNT(*) AS total

FROM orders
GROUP BY status;