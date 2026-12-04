IF DB_ID('MavenFuzzyFactory') IS NULL
    CREATE DATABASE MavenFuzzyFactory;
GO

USE MavenFuzzyFactory;
GO

/* ---------- Create tables (parents first) ---------- */
CREATE TABLE products (
    product_id    INT          NOT NULL,
    created_at    DATETIME2(0) NOT NULL,
    product_name  VARCHAR(100) NOT NULL,
    [year]        SMALLINT     NOT NULL,
    [month]       TINYINT      NOT NULL,
    CONSTRAINT pk_products PRIMARY KEY (product_id)
);

CREATE TABLE website_sessions (
    website_session_id INT          NOT NULL,
    created_at         DATETIME2(0) NOT NULL,
    user_id            INT          NOT NULL,
    is_repeat_session  BIT          NOT NULL,
    utm_source         VARCHAR(50)  NULL,
    utm_campaign       VARCHAR(50)  NULL,
    utm_content        VARCHAR(50)  NULL,
    device_type        VARCHAR(20)  NOT NULL,
    http_referer       VARCHAR(255) NULL,
    [year]             SMALLINT     NOT NULL,
    [month]            TINYINT      NOT NULL,
    CONSTRAINT pk_website_sessions PRIMARY KEY (website_session_id)
);

CREATE TABLE website_pageviews (
    website_pageview_id INT          NOT NULL,
    created_at          DATETIME2(0) NOT NULL,
    website_session_id  INT          NOT NULL,
    pageview_url        VARCHAR(100) NOT NULL,
    [year]              SMALLINT     NOT NULL,
    [month]             TINYINT      NOT NULL,
    CONSTRAINT pk_website_pageviews PRIMARY KEY (website_pageview_id),
    CONSTRAINT fk_pageviews_sessions
        FOREIGN KEY (website_session_id) REFERENCES website_sessions(website_session_id)
        ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id           INT           NOT NULL,
    created_at         DATETIME2(0)  NOT NULL,
    website_session_id INT           NOT NULL,
    user_id            INT           NOT NULL,
    primary_product_id INT           NOT NULL,
    items_purchased    TINYINT       NOT NULL,
    price_usd          DECIMAL(10,2) NOT NULL,
    cogs_usd           DECIMAL(10,2) NOT NULL,
    [year]             SMALLINT      NOT NULL,
    [month]            TINYINT       NOT NULL,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_sessions
        FOREIGN KEY (website_session_id) REFERENCES website_sessions(website_session_id),
    CONSTRAINT fk_orders_products
        FOREIGN KEY (primary_product_id) REFERENCES products(product_id)
);

CREATE TABLE order_items (
    order_item_id   INT           NOT NULL,
    created_at      DATETIME2(0)  NOT NULL,
    order_id        INT           NOT NULL,
    product_id      INT           NOT NULL,
    is_primary_item BIT           NOT NULL,
    price_usd       DECIMAL(10,2) NOT NULL,
    cogs_usd        DECIMAL(10,2) NOT NULL,
    [year]          SMALLINT      NOT NULL,
    [month]         TINYINT       NOT NULL,
    profit          DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_orders
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_order_items_products
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE order_item_refunds (
    order_item_refund_id INT           NOT NULL,
    created_at           DATETIME2(0)  NOT NULL,
    order_item_id        INT           NOT NULL,
    order_id             INT           NOT NULL,
    refund_amount_usd    DECIMAL(10,2) NOT NULL,
    [year]               SMALLINT      NOT NULL,
    [month]              TINYINT       NOT NULL,
    CONSTRAINT pk_order_item_refunds PRIMARY KEY (order_item_refund_id),
    CONSTRAINT fk_refunds_order_items
        FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_refunds_orders
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
GO

BULK INSERT products
FROM 'D:\Downloads\Cleaned(Maven+Fuzzy+Factory)\cleaned_products.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', FIELDQUOTE = '"', CODEPAGE = '65001', KEEPNULLS, TABLOCK);

BULK INSERT website_sessions
FROM 'D:\Downloads\Cleaned(Maven+Fuzzy+Factory)\cleaned_website_sessions.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', FIELDQUOTE = '"', CODEPAGE = '65001', KEEPNULLS, TABLOCK);

BULK INSERT website_pageviews
FROM 'D:\Downloads\Cleaned(Maven+Fuzzy+Factory)\cleaned_website_pageviews.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', FIELDQUOTE = '"', CODEPAGE = '65001', KEEPNULLS, TABLOCK);

BULK INSERT orders
FROM 'D:\Downloads\Cleaned(Maven+Fuzzy+Factory)\cleaned_orders.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', FIELDQUOTE = '"', CODEPAGE = '65001', KEEPNULLS, TABLOCK);

BULK INSERT order_items
FROM 'D:\Downloads\Cleaned(Maven+Fuzzy+Factory)\cleaned_order_items.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', FIELDQUOTE = '"', CODEPAGE = '65001', KEEPNULLS, TABLOCK);

BULK INSERT order_item_refunds
FROM 'D:\Downloads\Cleaned(Maven+Fuzzy+Factory)\cleaned_order_item_refunds.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', FIELDQUOTE = '"', CODEPAGE = '65001', KEEPNULLS, TABLOCK);
GO





/* ---------- Verify row counts ---------- */
SELECT 'products'           AS table_name, COUNT(*) AS row_count FROM products
UNION ALL SELECT 'website_sessions',   COUNT(*) FROM website_sessions
UNION ALL SELECT 'website_pageviews',  COUNT(*) FROM website_pageviews
UNION ALL SELECT 'orders',             COUNT(*) FROM orders
UNION ALL SELECT 'order_items',        COUNT(*) FROM order_items
UNION ALL SELECT 'order_item_refunds', COUNT(*) FROM order_item_refunds;

/* ---------- Check primary keys ---------- */
SELECT OBJECT_NAME(kc.parent_object_id) AS table_name,
       kc.name AS pk_name,
       c.name  AS column_name
FROM sys.key_constraints kc
JOIN sys.index_columns ic ON ic.object_id = kc.parent_object_id AND ic.index_id = kc.unique_index_id
JOIN sys.columns c        ON c.object_id = ic.object_id AND c.column_id = ic.column_id
WHERE kc.type = 'PK'
ORDER BY table_name;

/* ---------- Check foreign keys ---------- */
SELECT OBJECT_NAME(fk.parent_object_id)     AS child_table,
       fk.name                              AS fk_name,
       OBJECT_NAME(fk.referenced_object_id) AS parent_table,
       fk.delete_referential_action_desc    AS on_delete,
       fk.is_disabled
FROM sys.foreign_keys fk
ORDER BY child_table;

select * FROM products;
select * FROM website_sessions;
select * FROM website_pageviews;
select * FROM orders;
select * FROM order_items;
select * FROM order_item_refunds;


SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_item_refunds', COUNT(*) FROM order_item_refunds
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'website_sessions', COUNT(*) FROM website_sessions
UNION ALL SELECT 'website_pageviews', COUNT(*) FROM website_pageviews;