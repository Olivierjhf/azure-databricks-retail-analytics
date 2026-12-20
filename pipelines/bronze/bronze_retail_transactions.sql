

-- Bronze layer: Incremental retail data ingestion
-- Source: Azure Data Lake Storage Gen2
-- Ingestion engine: Databricks Auto Loader

CREATE OR REFRESH STREAMING TABLE retail_transactions
COMMENT 'Raw retail transactions ingested incrementally from ADLS Gen2 using Auto Loader.'
AS
SELECT
    Invoice AS invoice_id,
    StockCode AS stock_code,
    Description AS description,
    Quantity AS quantity,
    InvoiceDate AS invoice_date,
    Price AS unit_price,
    `Customer ID` AS customer_id,
    Country AS country,

    -- Ingestion metadata
    _metadata.file_name AS source_file_name,
    _metadata.file_path AS source_file_path,
    _metadata.file_modification_time AS source_file_modified_at,
    current_timestamp() AS ingestion_timestamp,

    -- Schema rescue
    _rescued_data

FROM STREAM read_files(
    '/Volumes/retail_analytics/landing/raw_files/',
    format => 'csv',
    header => true,
    inferSchema => false,
    schemaEvolutionMode => 'rescue'
);
