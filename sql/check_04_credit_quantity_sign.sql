SELECT
	InvoiceNo,
    StockCode,
	Quantity
FROM raw_data
WHERE Quantity IS NULL
	OR InvoiceNo IS NULL
	OR (InvoiceNo GLOB 'C*' AND Quantity > 0)
	OR (InvoiceNo NOT GLOB 'C*' AND Quantity < 0);
