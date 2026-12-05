SELECT

    category,

    COUNT(delivery_minutes) AS delivered_orders,

    ROUND(

        SUM(within_sla) * 100.0 /

        COUNT(delivery_minutes), 2

    ) AS compliance_pct

FROM orders

GROUP BY category

ORDER BY compliance_pct ASC;