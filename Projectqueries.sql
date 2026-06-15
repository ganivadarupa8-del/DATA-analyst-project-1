--1]
SELECT
    gender,
    SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY gender;
--2]
SELECT *
FROM customer
WHERE discount_applied = 'Yes'
AND purchase_amount >
(
    SELECT AVG(purchase_amount)
    FROM customer);
--3]
SELECT
    shipping_type,
    AVG(purchase_amount) AS avg_purchase
FROM customer
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;
--4]Do subscribed customers spend more?Average Spend & Total Revenue
SELECT
    subscription_status,
    AVG(purchase_amount) AS avg_spend,
    SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY subscription_status;
SELECT *
FROM customer
WHERE discount_applied = 'Yes'
AND purchase_amount >
(
    SELECT AVG(purchase_amount)
    FROM customer);
--5]
SELECT
    item_purchased,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN discount_applied='Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS discount_percentage
FROM customer
GROUP BY item_purchased
ORDER BY discount_percentage DESC
LIMIT 5;
--6]
SELECT
CASE
    WHEN previous_purchases = 0 THEN 'New'
    WHEN previous_purchases BETWEEN 1 AND 5 THEN 'Returning'
    ELSE 'Loyal'
END AS customer_segment,
COUNT(*) AS total_customers
FROM customer
GROUP BY customer_segment;
--7]
SELECT
        category,
       item_purchased,
        COUNT(*) AS total_purchases,
        ROW_NUMBER() OVER
        (
            PARTITION BY category
            ORDER BY COUNT(*) DESC
        ) AS rank_no
    FROM customer
    GROUP BY category, item_purchased
)
SELECT *
FROM product_sales
WHERE rank_no <= 3;
--8]
WITH product_sales AS
(
    SELECT
        category,
       item_purchased,
        COUNT(*) AS total_purchases,
        ROW_NUMBER() OVER
        (
            PARTITION BY category
            ORDER BY COUNT(*) DESC
        ) AS rank_no
    FROM customer
    GROUP BY category, item_purchased
)
SELECT *
FROM product_sales
WHERE rank_no <= 3;
--9]
SELECT
    subscription_status,
    COUNT(*) AS total_customers
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;
--10]
SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        ELSE '46+'
    END AS age_group,
    COUNT(*) AS customers
FROM customer
GROUP BY
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        ELSE '46+'
    END;