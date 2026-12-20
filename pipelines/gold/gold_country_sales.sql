-- Gold Layer: Country Sales Performance
-- Purpose: Aggregate retail performance by country
-- Grain: One record per country

CREATE OR REFRESH MATERIALIZED VIEW country_sales
COMMENT 'Country-level retail sales and financial performance'
AS

SELECT
    country,

    COUNT(*) AS total_transaction_records,

    COUNT_IF(transaction_type = 'SALE')
        AS sale_records,

    COUNT_IF(transaction_type = 'CANCELLATION')
        AS cancellation_records,

    COUNT_IF(transaction_type = 'RETURN_OR_ADJUSTMENT')
        AS return_adjustment_records,

    COUNT(DISTINCT invoice_id)
        AS total_invoices,

    COUNT(DISTINCT CASE
        WHEN transaction_type = 'SALE'
        THEN invoice_id
    END) AS sales_invoices,

    COUNT(DISTINCT customer_id)
        AS distinct_customers,

    COUNT(DISTINCT stock_code)
        AS distinct_products,

    SUM(CASE
        WHEN transaction_type = 'SALE'
        THEN quantity
        ELSE 0
    END) AS units_sold,

    SUM(quantity) AS net_quantity,

    SUM(CASE
        WHEN transaction_type = 'SALE'
        THEN transaction_amount
        ELSE 0
    END) AS gross_sales,

    SUM(CASE
        WHEN transaction_type = 'CANCELLATION'
        THEN transaction_amount
        ELSE 0
    END) AS cancellation_amount,

    SUM(CASE
        WHEN transaction_type = 'RETURN_OR_ADJUSTMENT'
        THEN transaction_amount
        ELSE 0
    END) AS return_adjustment_amount,

    SUM(transaction_amount) AS net_revenue,

    ROUND(
        TRY_DIVIDE(
            SUM(CASE
                WHEN transaction_type = 'SALE'
                THEN transaction_amount
                ELSE 0
            END),
            COUNT(DISTINCT CASE
                WHEN transaction_type = 'SALE'
                THEN invoice_id
            END)
        ), 2
    ) AS average_order_value,

    MIN(invoice_date) AS first_transaction_date,

    MAX(invoice_date) AS last_transaction_date

FROM retail_analytics.silver.retail_transactions

GROUP BY country;