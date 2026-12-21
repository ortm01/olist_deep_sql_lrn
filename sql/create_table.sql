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