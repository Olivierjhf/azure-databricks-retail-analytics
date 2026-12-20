-- Silver Layer: Retail Transactions
-- Purpose: Standardize, cast, enrich and remove
-- overlapping records from Bronze source files

CREATE OR REFRESH MATERIALIZED VIEW retail_transactions
COMMENT 'Standardized, enriched and cross-file deduplicated retail transactions'
AS

WITH standardized AS (

    SELECT
        NULLIF(TRIM(invoice_id), '') AS invoice_id,

        NULLIF(TRIM(stock_code), '') AS stock_code,

        NULLIF(TRIM(description), '') AS description,

        TRY_CAST(quantity AS INT) AS quantity,

        TRY_TO_TIMESTAMP(
            invoice_date,
            'M/d/yyyy H:mm'
        ) AS invoice_timestamp,

        TRY_CAST(unit_price AS DECIMAL(18,4))
            AS unit_price,

        NULLIF(TRIM(customer_id), '') AS customer_id,

        NULLIF(TRIM(country), '') AS country,

        source_file_name,
        source_file_path,
        source_file_modified_at,
        ingestion_timestamp,
        _rescued_data

    FROM retail_analytics.bronze.retail_transactions

),

-- Remove confirmed overlapping records
-- Retain the newer source file for the overlapping period

deduplicated AS (

    SELECT *
    FROM standardized

    WHERE NOT (
        source_file_name = 'retail_2009_2010.csv'
        AND CAST(invoice_timestamp AS DATE)
            BETWEEN DATE '2010-12-01'
                AND DATE '2010-12-09'
    )

)

SELECT
    invoice_id,
    stock_code,
    description,
    quantity,
    invoice_timestamp,

    CAST(invoice_timestamp AS DATE) AS invoice_date,

    unit_price,
    customer_id,
    country,

    CAST(quantity * unit_price AS DECIMAL(28,4))
        AS transaction_amount,

    CASE
        WHEN UPPER(invoice_id) LIKE 'C%'
            THEN 'CANCELLATION'
        WHEN quantity < 0
            THEN 'RETURN_OR_ADJUSTMENT'
        WHEN quantity > 0
            THEN 'SALE'
        ELSE 'UNKNOWN'
    END AS transaction_type,

    source_file_name,
    source_file_path,
    source_file_modified_at,
    ingestion_timestamp,
    _rescued_data

FROM deduplicated;