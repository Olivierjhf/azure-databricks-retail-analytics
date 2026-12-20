-- Gold Layer: Customer Sales Performance
-- Purpose: Analyze customer purchasing and financial behavior
-- Grain: One record per identified customer

CREATE OR REFRESH MATERIALIZED VIEW customer_sales
COMMENT 'Customer-level purchasing behavior and financial performance'
AS

SELECT
    customer_id,

    COUNT(*) AS total_transaction_records,

    COUNT(DISTINCT invoice_id)
        AS total_invoices,

    COUNT(DISTINCT CASE
        WHEN transaction_type = 'SALE'
        THEN invoice_id
    END) AS sales_invoices,

    COUNT(DISTINCT CASE
        WHEN transaction_type = 'SALE'
        THEN stock_code
    END) AS distinct_products_purchased,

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

    SUM(transaction_amount)
        AS net_revenue,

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
        ),
        4
    ) AS average_order_value,

    MIN(invoice_date)
        AS first_transaction_date,

    MAX(invoice_date)
        AS last_transaction_date,

    MIN(CASE
        WHEN transaction_type = 'SALE'
        THEN invoice_date
    END) AS first_purchase_date,

    MAX(CASE
        WHEN transaction_type = 'SALE'
        THEN invoice_date
    END) AS last_purchase_date,

    DATEDIFF(
        MAX(CASE
            WHEN transaction_type = 'SALE'
            THEN invoice_date
        END),
        MIN(CASE
            WHEN transaction_type = 'SALE'
            THEN invoice_date
        END)
    ) AS customer_lifespan_days

FROM retail_analytics.silver.retail_transactions

WHERE customer_id IS NOT NULL
    AND TRIM(customer_id) <> ''

GROUP BY customer_id;