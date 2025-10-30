SELECT
	InvoiceNo,
	StockCode,
	COUNT(*) AS duplicate_count
FROM raw_data
GROUP BY InvoiceNo, StockCode
HAVING COUNT(*) > 1;
