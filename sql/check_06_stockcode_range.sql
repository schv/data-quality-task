WITH base AS (
	SELECT
		InvoiceNo,
		StockCode,
		TRIM(StockCode) AS normalized_stock_code
	FROM raw_data
),
violations AS (
	SELECT
		InvoiceNo,
		StockCode,
		normalized_stock_code,
		CASE
			WHEN StockCode IS NULL THEN 'StockCode is NULL'
			WHEN normalized_stock_code = '' THEN 'StockCode empty after trim'
			WHEN StockCode <> normalized_stock_code THEN 'StockCode has surrounding whitespace'
			WHEN normalized_stock_code NOT GLOB '[1-9][0-9][0-9][0-9][0-9]' THEN 'StockCode not a 5-digit integer between 10000 and 99999'
		END AS failure_reason
	FROM base
)
SELECT
	InvoiceNo,
	StockCode,
	normalized_stock_code,
	failure_reason
FROM violations
WHERE failure_reason IS NOT NULL;
