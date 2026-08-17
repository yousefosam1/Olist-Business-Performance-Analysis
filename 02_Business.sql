/* =====================================================
   Olist E-Commerce Business Performance Analysis
   File: 02_Business_Analysis.sql
   Purpose: Business Analysis & Key Business Questions
   Author: Yousef Osam El-Din
   ===================================================== */

   /* =====================================================
   1. Total Revenue
   ===================================================== */

SELECT
    SUM(price) AS Total_Revenue
FROM olist_order_items_dataset;


/* =====================================================
   2. Total Orders
   ===================================================== */

SELECT
    COUNT(DISTINCT order_id) AS Total_Orders
FROM olist_orders_dataset;

/* =====================================================
   3. Average Order Value
   ===================================================== */

SELECT
    SUM(price) / COUNT(DISTINCT order_id) AS Average_Order_Value
FROM olist_order_items_dataset;


/* =====================================================
   4. Monthly Revenue Trend
   ===================================================== */

SELECT
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    Order_Year,
    Order_Month;


/* =====================================================
   5. Yearly Revenue
   ===================================================== */

SELECT
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp)
ORDER BY
    Order_Year;



    /* =====================================================
   6. Revenue by Product Category
   ===================================================== */

SELECT
    p.product_category_name,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_category_name
ORDER BY
    Total_Revenue DESC;


/* =====================================================
   7. Top 10 Product Categories
   ===================================================== */

SELECT TOP 10
    p.product_category_name,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_category_name
ORDER BY
    Total_Revenue DESC;


/* =====================================================
   8. Average Product Price
   ===================================================== */

SELECT
    AVG(price) AS Average_Product_Price
FROM olist_order_items_dataset;


/* =====================================================
   9. Freight Cost by Product Category
   ===================================================== */

SELECT
    p.product_category_name,
    SUM(oi.freight_value) AS Total_Freight
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_category_name
ORDER BY
    Total_Freight DESC;


/* =====================================================
   10. Revenue by Product Photo Quantity
   ===================================================== */

SELECT
    p.product_photos_qty,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_photos_qty
ORDER BY
    Total_Revenue DESC;

    /* =====================================================
   11. Revenue by Customer State
   ===================================================== */

SELECT
    c.customer_state,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state
ORDER BY
    Total_Revenue DESC;


/* =====================================================
   12. Revenue by Customer City
   ===================================================== */

SELECT
    c.customer_city,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_city
ORDER BY
    Total_Revenue DESC;


    /* =====================================================
   13. Total Customers
   ===================================================== */

SELECT
    COUNT(DISTINCT customer_id) AS Total_Customers
FROM olist_customers_dataset;


/* =====================================================
   14. Customers by State
   ===================================================== */

SELECT
    customer_state,
    COUNT(DISTINCT customer_id) AS Total_Customers
FROM olist_customers_dataset
GROUP BY
    customer_state
ORDER BY
    Total_Customers DESC;


/* =====================================================
   15. Monthly Customer Activity
   ===================================================== */

SELECT
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month,
    COUNT(DISTINCT c.customer_id) AS Total_Customers
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    Order_Year,
    Order_Month;


    /* =====================================================
   16. Top 10 Sellers by Revenue
   ===================================================== */

SELECT TOP 10
    s.seller_id,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY
    s.seller_id
ORDER BY
    Total_Revenue DESC;


/* =====================================================
   17. Seller Revenue by State
   ===================================================== */

SELECT
    s.seller_id,
    s.seller_state,
    SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset oi
JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY
    s.seller_id,
    s.seller_state
ORDER BY
    Total_Revenue DESC;


/* =====================================================
   18. Average Revenue per Seller
   ===================================================== */

SELECT
    s.seller_id,
    s.seller_state,
    AVG(oi.price) AS Average_Revenue
FROM olist_order_items_dataset oi
JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY
    s.seller_id,
    s.seller_state
ORDER BY
    Average_Revenue DESC;


/* =====================================================
   19. Orders per Seller
   ===================================================== */

SELECT
    s.seller_id,
    COUNT(DISTINCT oi.order_id) AS Total_Orders
FROM olist_order_items_dataset oi
JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY
    s.seller_id
ORDER BY
    Total_Orders DESC;


    /* =====================================================
   20. Orders by Payment Type
   ===================================================== */

SELECT
    payment_type,
    COUNT(order_id) AS Total_Orders
FROM olist_order_payments_dataset
GROUP BY
    payment_type
ORDER BY
    Total_Orders DESC;


/* =====================================================
   21. Orders by Payment Installments
   ===================================================== */

SELECT
    payment_installments,
    COUNT(order_id) AS Total_Orders
FROM olist_order_payments_dataset
GROUP BY
    payment_installments
ORDER BY
    payment_installments;


/* =====================================================
   22. Average Payment Value
   ===================================================== */

SELECT
    AVG(payment_value) AS Average_Payment
FROM olist_order_payments_dataset;


/* =====================================================
   23. Revenue by Payment Type
   ===================================================== */

SELECT
    payment_type,
    SUM(payment_value) AS Total_Revenue
FROM olist_order_payments_dataset
GROUP BY
    payment_type
ORDER BY
    Total_Revenue DESC;


    /* =====================================================
   24. Average Delivery Days
   ===================================================== */

SELECT
    AVG(
        DATEDIFF(
            DAY,
            order_purchase_timestamp,
            order_delivered_customer_date
        )
    ) AS Average_Delivery_Days
FROM olist_orders_dataset
WHERE
    order_delivered_customer_date IS NOT NULL;


/* =====================================================
   25. Late Orders
   ===================================================== */

SELECT
    COUNT(order_id) AS Late_Orders
FROM olist_orders_dataset
WHERE
    order_delivered_customer_date > order_estimated_delivery_date;


/* =====================================================
   26. Average Delivery Days by Customer State
   ===================================================== */

SELECT
    c.customer_state,
    AVG(
        DATEDIFF(
            DAY,
            o.order_purchase_timestamp,
            o.order_delivered_customer_date
        )
    ) AS Average_Delivery_Days
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE
    o.order_delivered_customer_date IS NOT NULL
GROUP BY
    c.customer_state
ORDER BY
    Average_Delivery_Days;



    /* =====================================================
   27. Average Review Score
   ===================================================== */

SELECT
    AVG(review_score) AS Average_Review
FROM olist_order_reviews_dataset;


/* =====================================================
   28. Delivery Days by Review Score
   ===================================================== */

SELECT
    r.review_score,
    AVG(
        DATEDIFF(
            DAY,
            o.order_purchase_timestamp,
            o.order_delivered_customer_date
        )
    ) AS Average_Delivery_Days
FROM olist_order_reviews_dataset r
JOIN olist_orders_dataset o
    ON r.order_id = o.order_id
WHERE
    o.order_delivered_customer_date IS NOT NULL
GROUP BY
    r.review_score
ORDER BY
    r.review_score;


/* =====================================================
   29. Review Distribution
   ===================================================== */

SELECT
    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END AS Review_Type,

    COUNT(*) AS Total_Reviews

FROM olist_order_reviews_dataset

GROUP BY
    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END;



    /* =====================================================
   30. Late Orders by Customer State
   ===================================================== */

SELECT
    c.customer_state,

    COUNT(*) AS Total_Orders,

    SUM(
        CASE
            WHEN o.order_delivered_customer_date >
                 o.order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS Late_Orders

FROM olist_orders_dataset o

JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id

GROUP BY
    c.customer_state

ORDER BY
    Late_Orders DESC;
























