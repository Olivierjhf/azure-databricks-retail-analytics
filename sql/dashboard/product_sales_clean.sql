SELECT *
FROM retail_analytics.gold.product_sales
WHERE product_description IS NOT NULL
  AND TRIM(product_description) <> ''
  AND LOWER(TRIM(product_description)) NOT IN (
      'check',
      'postage',
      'cant find'
  )
  AND units_sold > 0;
