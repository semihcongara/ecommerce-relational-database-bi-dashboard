-- ==========================================
-- STEP 03: IMPORT RAW CSV FILES
-- ==========================================
-- Loads the nine Olist CSV files from data/raw/ into the tables created in 02_create_tables.sql.
-- Run with psql from the project root folder (\copy reads the files from your own computer).
-- In pgAdmin, use Import/Export Data on each table with the same options (CSV, header, UTF8).

\copy customers                    FROM 'data/raw/olist_customers_dataset.csv'          WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy orders                       FROM 'data/raw/olist_orders_dataset.csv'             WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy order_items                  FROM 'data/raw/olist_order_items_dataset.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy order_payments               FROM 'data/raw/olist_order_payments_dataset.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy order_reviews                FROM 'data/raw/olist_order_reviews_dataset.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy products                     FROM 'data/raw/olist_products_dataset.csv'           WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy sellers                      FROM 'data/raw/olist_sellers_dataset.csv'            WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy geolocation                  FROM 'data/raw/olist_geolocation_dataset.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy product_category_translation FROM 'data/raw/product_category_name_translation.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
