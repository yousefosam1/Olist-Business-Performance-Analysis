/* =====================================================
   Olist E-Commerce Business Performance Analysis
   File: 01_Data_Cleaning.sql
   Purpose: Data Cleaning & Preparation
   Author: Yousef Mosbah
   ===================================================== */

   /* =====================================================
   1. Orders Cleaning & Delivery Preparation
   ===================================================== */

CREATE VIEW vw_orders_clean AS

SELECT

    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,

    -- Calculate delivery duration in days
    DATEDIFF(
        DAY,
        order_purchase_timestamp,
        order_delivered_customer_date
    ) AS Delivery_Days,

    -- Classify delivery performance
    CASE
        WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 'Late'
        ELSE 'On Time'
    END AS Delivery_Status

FROM olist_orders_dataset

WHERE
    order_purchase_timestamp IS NOT NULL
    AND order_status <> 'canceled';



/* =====================================================
   2. Order Items Cleaning
   ===================================================== */

CREATE VIEW vw_order_items_clean AS

SELECT

    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value

FROM olist_order_items_dataset

WHERE
    price > 0
    AND freight_value >= 0;



/* =====================================================
   3. Product Cleaning & Preparation
   ===================================================== */

CREATE VIEW vw_products_clean AS

SELECT
    product_id,
    ISNULL(product_category_name,'Unknown') AS product_category_name,
    ISNULL(TRY_CAST(product_name_lenght AS INT),0) AS product_name_lenght,
    ISNULL(TRY_CAST(product_description_lenght AS INT),0) AS product_description_lenght,
    ISNULL(TRY_CAST(product_photos_qty AS INT),0) AS product_photos_qty,
    TRY_CAST(product_weight_g AS FLOAT) AS product_weight_g,
    TRY_CAST(product_length_cm AS FLOAT) AS product_length_cm,
    TRY_CAST(product_height_cm AS FLOAT) AS product_height_cm,
    TRY_CAST(product_width_cm AS FLOAT) AS product_width_cm,

    TRY_CAST(product_length_cm AS FLOAT)
    *
    TRY_CAST(product_width_cm AS FLOAT)
    *
    TRY_CAST(product_height_cm AS FLOAT) AS Product_Volume

FROM olist_products_dataset

WHERE
    TRY_CAST(product_weight_g AS FLOAT) > 0
    AND TRY_CAST(product_length_cm AS FLOAT) > 0
    AND TRY_CAST(product_width_cm AS FLOAT) > 0
    AND TRY_CAST(product_height_cm AS FLOAT) > 0;



/* =====================================================
   4. Customer Cleaning
   ===================================================== */

CREATE VIEW vw_customers_clean AS

SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state

FROM olist_customers_dataset

WHERE
    customer_zip_code_prefix IS NOT NULL
    AND customer_city IS NOT NULL
    AND customer_state IS NOT NULL;

    

/* =====================================================
   5. Seller Cleaning
   ===================================================== */

CREATE VIEW vw_sellers_clean AS

SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state

FROM olist_sellers_dataset

WHERE
    seller_zip_code_prefix IS NOT NULL
    AND seller_city IS NOT NULL
    AND seller_state IS NOT NULL;



/* =====================================================
   6. Payment Cleaning
   ===================================================== */

CREATE VIEW vw_payments_clean AS

SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value

FROM olist_order_payments_dataset

WHERE
    payment_value > 0;



/* =====================================================
   7. Review Cleaning & Classification
   ===================================================== */

CREATE VIEW vw_reviews_clean AS

SELECT
    review_id,
    order_id,
    review_score,
    review_creation_date,
    review_answer_timestamp,

    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END AS Review_Type

FROM olist_order_reviews_dataset

WHERE
    review_score BETWEEN 1 AND 5;



/* =====================================================
   8. Geolocation Preparation
   ===================================================== */

CREATE VIEW vw_geolocation_clean AS

SELECT
    geolocation_zip_code_prefix,
    geolocation_city,
    geolocation_state,
    geolocation_lat,
    geolocation_lng

FROM olist_geolocation_dataset;



/* =====================================================
   9. Data Validation
   ===================================================== */

-- Check for unexpected NULL product categories
SELECT *
FROM vw_products_clean
WHERE product_category_name IS NULL;


-- Check for unexpected NULL product photo quantities
SELECT *
FROM vw_products_clean
WHERE product_photos_qty IS NULL;


-- Check row counts after cleaning
SELECT COUNT(*) AS Total_Orders
FROM vw_orders_clean;

SELECT COUNT(*) AS Total_Customers
FROM vw_customers_clean;

SELECT COUNT(*) AS Total_Products
FROM vw_products_clean;

SELECT COUNT(*) AS Total_Sellers
FROM vw_sellers_clean;

SELECT COUNT(*) AS Total_Payments
FROM vw_payments_clean;

SELECT COUNT(*) AS Total_Reviews
FROM vw_reviews_clean;

SELECT COUNT(*) AS Total_Order_Items
FROM vw_order_items_clean;

SELECT COUNT(*) AS Total_Geolocation
FROM vw_geolocation_clean;


















