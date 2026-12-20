-- Gold Layer: Monthly Sales
-- Purpose: Monthly retail business performance metrics
-- Grain: One record per calendar month

CREATE OR REFRESH MATERIALIZED VIEW monthly_sales
COMMENT 'Monthly retail sales and financial performance metrics'
AS

SELECT
    CAST(DATE_TRUNC('MONTH', invoice_date) AS DATE)
        AS sales_month,

    YEAR(invoice_date) AS sales_year,

    MONTH(invoice_date) AS month_number,

    COUNT(*) AS total_transaction_records,

    COUNT(DISTINCT invoice_date)
        AS active_transaction_days,

    COUNT(DISTINCT CASE
        WHEN transaction_type = 'SALE'
        THEN invoice_id
    END) AS total_sales_invoices,

    COUNT(DISTINCT CASE
        WHEN transaction_type = 'SALE'
        THEN customer_id
    END) AS total_customers,

    SUM(CASE
        WHEN transaction_type = 'SALE'
        THEN quantity
        ELSE 0
    END) AS total_units_sold,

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
        ),
        4
    ) AS average_order_value

FROM retail_analytics.silver.retail_transactions

WHERE invoice_date IS NOT NULL

GROUP BY
    CAST(DATE_TRUNC('MONTH', invoice_date) AS DATE),
    YEAR(invoice_date),
    MONTH(invoice_date);