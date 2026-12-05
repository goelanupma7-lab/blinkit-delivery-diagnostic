WITH cell_metrics AS (

    SELECT

        s.city,

        s.cluster,

        h.band,

        s.cluster || ' - ' || h.band AS cell_label,


        COUNT(o.order_id) AS delivered_orders,

        SUM(o.within_sla) AS within_sla_orders,


        ROUND(

            SUM(o.within_sla) * 100.0 /

            COUNT(o.delivery_minutes),

            2

        ) AS compliance_pct,


        ROUND(AVG(o.delivery_minutes), 2) AS avg_minutes


    FROM orders o


    INNER JOIN dark_stores s

        ON o.store_id = s.store_id


    INNER JOIN hour_bands h

        ON STRFTIME('%H', o.order_ts) = h.hour_text


    WHERE o.status = 'Delivered'


    GROUP BY

        s.city,

        s.cluster,

        h.band


    HAVING COUNT(o.order_id) >= 150
),

ranked_cells AS (

    SELECT

        *,

        RANK() OVER (

            PARTITION BY city

            ORDER BY compliance_pct ASC

        ) AS rank_in_city,


        RANK() OVER (

            ORDER BY compliance_pct ASC

        ) AS rank_overall


    FROM cell_metrics
),

selected_cells AS (

    SELECT city, cluster, band

    FROM ranked_cells

    WHERE rank_in_city = 1


    UNION


    SELECT city, cluster, band

    FROM ranked_cells

    WHERE rank_overall = (
 
       SELECT MAX(rank_overall)

        FROM ranked_cells
    )
)


SELECT

    o.order_id,

    s.city,

    s.cluster,

    h.band,

    o.delivery_minutes


FROM orders o


INNER JOIN dark_stores s

    ON o.store_id = s.store_id


INNER JOIN hour_bands h

    ON STRFTIME('%H', o.order_ts) = h.hour_text


INNER JOIN selected_cells sc

    ON s.city = sc.city

    AND s.cluster = sc.cluster

    AND h.band = sc.band


WHERE o.status = 'Delivered'


ORDER BY

    s.cluster,

    h.band,

    o.order_id;