WITH daily AS (

    SELECT

        order_date,

        COUNT(*) AS delivered_orders,

        SUM(within_sla) AS within_sla_orders

    FROM orders

    WHERE status = 'Delivered'

    GROUP BY order_date
),
ranked AS (

    SELECT

        *,

        ROW_NUMBER() OVER (ORDER BY order_date ASC) AS day_num,

        COUNT(*) OVER () AS total_days

    FROM daily

)

SELECT

    ROUND(

        (SELECT SUM(within_sla) * 100.0 /

         COUNT(delivery_minutes)

         FROM orders), 2

    ) AS overall_compliance_pct,


    ROUND(
 
       SUM(CASE WHEN day_num <= 7

            THEN within_sla_orders ELSE 0 END) * 100.0 /

        SUM(CASE WHEN day_num <= 7

            THEN delivered_orders ELSE 0 END), 2

    ) AS first_7_days_pct,


    ROUND(

        SUM(CASE WHEN day_num > total_days - 7

            THEN within_sla_orders ELSE 0 END) * 100.0 /

        SUM(CASE WHEN day_num > total_days - 7

            THEN delivered_orders ELSE 0 END), 2
    ) AS last_7_days_pct

FROM ranked;