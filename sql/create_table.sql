CREATE TABLE olist.sellers (
    seller_id              TEXT,
    seller_zip_code_prefix TEXT,
    seller_city            TEXT,
    seller_state           TEXT
);

COPY olist.sellers
FROM '/data/olist_sellers_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');


CREATE TABLE olist.customers (
    customer_id              TEXT,
    customer_unique_id       TEXT,
    customer_zip_code_prefix TEXT,
    customer_city            TEXT,
    customer_state           TEXT
);

COPY olist.customers
FROM '/data/olist_customers_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');


CREATE TABLE olist.products (
    product_id                 TEXT,
    product_category_name      TEXT,
    product_name_lenght        INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty         INTEGER,
    product_weight_g           INTEGER,
    product_length_cm          INTEGER,
    product_height_cm          INTEGER,
    product_width_cm           INTEGER
);

COPY olist.products
FROM '/data/olist_products_dataset.csv'
WITH (
    FORMAT csv, HEADER true, ENCODING 'UTF8',
    FORCE_NULL (product_category_name, product_name_lenght, product_description_lenght,
                product_photos_qty, product_weight_g, product_length_cm,
                product_height_cm, product_width_cm)
);
#эту рутину сделал ии (вся рутина которая будет ии пишет большими буквами)

CREATE TABLE olist.orders (
    order_id                      TEXT,
    customer_id                   TEXT,
    order_status                  TEXT,
    order_purchase_timestamp      TIMESTAMP,
    order_approved_at             TIMESTAMP,
    order_delivered_carrier_date  TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

COPY olist.orders
FROM '/data/olist_orders_dataset.csv'
WITH (
    FORMAT csv, HEADER true, ENCODING 'UTF8',
    FORCE_NULL (order_approved_at, order_delivered_carrier_date,
                order_delivered_customer_date)
);


CREATE TABLE olist.order_items (
    order_id            TEXT,
    order_item_id       INTEGER,
    product_id          TEXT,
    seller_id           TEXT,
    shipping_limit_date TIMESTAMP,
    price               NUMERIC(10,2),
    freight_value       NUMERIC(10,2)
);

COPY olist.order_items
FROM '/data/olist_order_items_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');


CREATE TABLE olist.order_payments (
    order_id             TEXT,
    payment_sequential   INTEGER,
    payment_type         TEXT,
    payment_installments INTEGER,
    payment_value        NUMERIC(10,2)
);

COPY olist.order_payments
FROM '/data/olist_order_payments_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

CREATE TABLE olist.order_reviews (
    review_id               TEXT,
    order_id                TEXT,
    review_score            INTEGER,
    review_comment_title    TEXT,
    review_comment_message  TEXT,
    review_creation_date    TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);

COPY olist.order_reviews
FROM '/data/olist_order_reviews_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');


CREATE TABLE olist.geolocation (
    geolocation_zip_code_prefix TEXT,
    geolocation_lat             DOUBLE PRECISION,
    geolocation_lng             DOUBLE PRECISION,
    geolocation_city            TEXT,
    geolocation_state           TEXT
);

COPY olist.geolocation
FROM '/data/olist_geolocation_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
