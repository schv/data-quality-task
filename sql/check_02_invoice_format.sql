WITH base AS (
	SELECT
		InvoiceNo,
		TRIM(InvoiceNo) AS normalized_invoice_no
	FROM raw_data
),
violations AS (
	SELECT
		InvoiceNo,
		normalized_invoice_no,
		CASE
			WHEN InvoiceNo IS NULL THEN 'InvoiceNo is NULL'
			WHEN normalized_invoice_no = '' THEN 'InvoiceNo empty after trim'
			WHEN InvoiceNo <> normalized_invoice_no THEN 'InvoiceNo has surrounding whitespace'
			WHEN NOT (
				normalized_invoice_no GLOB '[1-9][0-9][0-9][0-9][0-9][0-9]'
				OR normalized_invoice_no GLOB 'C[1-9][0-9][0-9][0-9][0-9][0-9]'
			) THEN 'InvoiceNo does not match expected pattern'
		END AS failure_reason
	FROM base
)
SELECT
	InvoiceNo,
	normalized_invoice_no,
	failure_reason
FROM violations
WHERE failure_reason IS NOT NULL;