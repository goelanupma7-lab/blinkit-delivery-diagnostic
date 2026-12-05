SELECT

    order_date,

    COUNT(*) AS delivered_orders,

    ROUND(

        SUM(within_sla) * 100.0 / COUNT(*),

        2

    ) AS compliance_pct

FROM orders

WHERE status = 'Delivered'

GROUP BY order_date

ORDER BY order_date ASC;