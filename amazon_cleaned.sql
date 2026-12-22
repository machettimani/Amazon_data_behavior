
select * from amazon_cleaned limit 10

--Q1 What is the total revenue, total orders, total quantity and average order value?
SELECT
    SUM(amount::NUMERIC) AS total_revenue,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(qty) AS total_quantity,

    ROUND(
        (
            SUM(amount::NUMERIC) /
            NULLIF(COUNT(DISTINCT order_id), 0)
        ),
        2
    ) AS average_order_value

FROM amazon_cleaned;



-- Q2 What is the monthly revenue trend?
SELECT
    DATE_TRUNC(
        'month',
        TO_DATE("date", 'MM-DD-YY')
    )::DATE AS month,

    ROUND(SUM(amount::NUMERIC), 2) AS monthly_revenue

FROM amazon_cleaned

GROUP BY 1

ORDER BY 1;


--Q3 Which product categories generate the highest revenue and quantity?
SELECT
    category,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    SUM(qty) AS total_quantity

FROM amazon_cleaned

GROUP BY category

ORDER BY total_revenue DESC;



---Q4 What are the top 10 products generating the highest revenue?
SELECT
    sku,
    category,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    SUM(qty) AS total_quantity

FROM amazon_cleaned

GROUP BY sku, category

ORDER BY total_revenue DESC

LIMIT 10;



--Q5 Which product sizes have the highest demand?
SELECT
    size,

    SUM(qty) AS total_quantity,

    COUNT(DISTINCT order_id) AS total_orders

FROM amazon_cleaned

GROUP BY size

ORDER BY total_quantity DESC;




--Q6. Which top 10 styles generate the highest revenue?
SELECT
    style,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    SUM(qty) AS total_quantity

FROM amazon_cleaned

GROUP BY style

ORDER BY total_revenue DESC

LIMIT 10;



--Q7. What is the distribution of orders across different order statuses?
SELECT
    status,

    COUNT(DISTINCT order_id) AS total_orders

FROM amazon_cleaned

GROUP BY status

ORDER BY total_orders DESC;



--Q8. Which courier status has the highest number of orders?
SELECT
    courier_status,

    COUNT(DISTINCT order_id) AS total_orders

FROM amazon_cleaned

GROUP BY courier_status

ORDER BY total_orders DESC;


--Q9. How do Standard and Expedited shipping services compare?
SELECT
    "ship-service-level",

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    SUM(qty) AS total_quantity

FROM amazon_cleaned

GROUP BY "ship-service-level"

ORDER BY total_revenue DESC;


--Q10. Which fulfilment method generates the highest revenue?
SELECT
    fulfilment,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    SUM(qty) AS total_quantity

FROM amazon_cleaned

GROUP BY fulfilment

ORDER BY total_revenue DESC;





--Q11. Which top 10 states generate the highest revenue?
SELECT
    "ship-state",

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    COUNT(DISTINCT order_id) AS total_orders

FROM amazon_cleaned

GROUP BY "ship-state"

ORDER BY total_revenue DESC

LIMIT 10;



--Q12. Which top 10 cities have the highest number of orders?
SELECT
    "ship-city",

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue

FROM amazon_cleaned

GROUP BY "ship-city"

ORDER BY total_orders DESC

LIMIT 10;



--Q13. How do B2B and B2C sales compare?
SELECT
    b2b,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    SUM(qty) AS total_quantity

FROM amazon_cleaned

GROUP BY b2b

ORDER BY total_revenue DESC;



--Q14. How do promotional orders compare with non-promotional orders?
SELECT
    CASE
        WHEN "promotion-ids" IS NULL
          OR TRIM("promotion-ids"::TEXT) = ''
          OR LOWER(TRIM("promotion-ids"::TEXT))
             IN ('unknown', 'no promotion', 'none', 'nan')
        THEN 'No Promotion'

        ELSE 'Promotion Applied'
    END AS promotion_type,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(amount::NUMERIC), 2) AS total_revenue,

    SUM(qty) AS total_quantity

FROM amazon_cleaned

GROUP BY promotion_type

ORDER BY total_revenue DESC;