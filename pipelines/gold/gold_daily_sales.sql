-- Gold Layer: Daily Sales
-- Purpose: Aggregate daily retail business metrics
-- Grain: One record per invoice date

CREATE OR REFRESH MATERIALIZED VIEW daily_sales
COMMENT 'Daily retail sales and transaction performance'
AS

SELECT
    invoice_date,

    YEAR(invoice_date) AS sales_year,

    MONTH(invoice_date) AS sales_month,

    DAY(invoice_date) AS sales_day,

    COUNT(*) AS total_transaction_records,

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

    CURRENT_TIMESTAMP() AS gold_updated_at

FROM retail_analytics.silver.retail_transactions

WHERE invoice_date IS NOT NULL

GROUP BY invoice_date;