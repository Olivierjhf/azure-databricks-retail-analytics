-- Gold Layer: Product Sales Performance
-- Purpose: Aggregate retail performance by product
-- Grain: One record per stock_code

CREATE OR REFRESH MATERIALIZED VIEW product_sales
COMMENT 'Product-level retail sales and financial performance'
AS

SELECT
    stock_code,

    MAX_BY(
        description,
        STRUCT(invoice_timestamp, description)
    ) FILTER (WHERE description IS NOT NULL)
        AS product_description,

    COUNT(*) AS total_transaction_records,

    COUNT(DISTINCT invoice_id)
        AS total_invoices,

    COUNT(DISTINCT customer_id)
        AS unique_customers,

    COUNT(DISTINCT CASE
        WHEN transaction_type = 'SALE'
        THEN customer_id
    END) AS purchasing_customers,

    COUNT(DISTINCT CASE
        WHEN transaction_type = 'SALE'
        THEN invoice_id
    END) AS sales_invoices,

    COUNT_IF(transaction_type = 'SALE')
        AS sales_records,

    COUNT_IF(transaction_type = 'CANCELLATION')
        AS cancellation_records,

    COUNT_IF(transaction_type = 'RETURN_OR_ADJUSTMENT')
        AS return_adjustment_records,

    SUM(CASE
        WHEN transaction_type = 'SALE'
        THEN quantity
        ELSE 0
    END) AS units_sold,

    SUM(CASE
        WHEN transaction_type = 'CANCELLATION'
        THEN ABS(quantity)
        ELSE 0
    END) AS units_cancelled,

    SUM(CASE
        WHEN transaction_type = 'RETURN_OR_ADJUSTMENT'
        THEN ABS(quantity)
        ELSE 0
    END) AS units_returned,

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
            SUM(CASE
                WHEN transaction_type = 'SALE'
                THEN quantity
                ELSE 0
            END)
        ),
        4
    ) AS average_selling_price,

    MIN(invoice_date) AS first_transaction_date,

    MAX(invoice_date) AS last_transaction_date

FROM retail_analytics.silver.retail_transactions

GROUP BY stock_code;