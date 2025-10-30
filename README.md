# Data Quality Test Task

Online Retail dataset from the UCI Machine Learning Repository  
Source:  https://www.kaggle.com/datasets/carrie1/ecommerce-data

## Dataset schema
https://archive.ics.uci.edu/dataset/352/online+retail
| Field       | Role    | Type        | Data Type   | Description                                                                                                                        | Units    | Missing Values |
| ----------- | ------- | ----------- | ----------- | ---------------------------------------------------------------------------------------------------------------------------------  | -------- | -------------- |
| InvoiceNo   | ID      | Categorical | Text        | A 6-digit integral number uniquely assigned to each transaction. If this code starts with letter 'C', it indicates a cancellation. |          | no             |
| StockCode   | ID      | Categorical | Text        | A 5-digit integral number uniquely assigned to each distinct product.                                                              |          | no             |
| Description | Feature | Categorical | Text        | Product name.                                                                                                                      |          | no             |
| Quantity    | Feature | Integer     | Integer     | The quantities of each product (item) per transaction.                                                                             |          | no             |
| InvoiceDate | Feature | Date        | Datetime    | The day and time when each transaction was generated.                                                                              |          | no             |
| UnitPrice   | Feature | Continuous  | Float >= 0  | Product price per unit.                                                                                                            | sterling | no             |
| CustomerID  | Feature | Categorical | Integer > 0 | A 5-digit integral number uniquely assigned to each customer.                                                                      |          | no             |
| Country     | Feature | Categorical | Enum        | The name of the country where each customer resides.                                                                               |          | no             |

## Quality Checks
I chose to implement 2, 3, 4, 16, 22

| No. | Fields               | Logic                                                   | Dimensions   | Severity |
| --- | ---                  | ---                                                     | ---          | ---      |
| 1   | InvoiceNo            | not null                                                | Completeness | Critical |
| 2   | InvoiceNo            | "" or "C" plus int, 100000 <= Int <= 999999             | Validity     | Critical |
| 3   | InvoiceNo, StockCode | unique                                                  | Uniqueness   | Critical |
| 4   | InvoiceNo, Quantity  | `C******` => quantity < 0 else quantity > 0             | Consistency  | Critical |
| 5   | StockCode            | not null                                                | Completeness | Critical |
| 6   | StockCode            | 10000 <= Int <= 99999                                   | Validity     | Warning  |
| 7   | Description          | not null                                                | Completeness | Warning  |
| 8   | Description          | all letters are upper case                              | Consistency  | Warning  |
| 9   | Description          | UTF-8 text                                              | Validity     | Critical |
| 10  | Description          | limit symbols usable                                    | Validity     | Warning  |
| 11  | Quantity             | not null                                                | Completeness | Critical |
| 12  | Quantity             | Integer != 0                                            | Accuracy     | Warning  |
| 13  | InvoiceDate          | not null                                                | Completeness | Warning  |
| 14  | InvoiceDate          | between 2010-2012                                       | Accuracy     | Warning  |
| 15  | InvoiceDate          | not in future                                           | Validity     | Critical |
| 16  | InvoiceDate          | in format MM/DD/YYYY HH:MM                              | Validity     | Warning  |
| 17  | UnitPrice            | not null                                                | Completeness | Critical |
| 18  | UnitPrice            | Integer >= 0                                            | Validity     | Critical |
| 19  | CustomerID           | not null                                                | Completeness | Warning  |
| 20  | CustomerID           | 10000 <= Int <= 99999                                   | Validity     | Warning  |
| 21  | Country              | not null                                                | Completeness | Warning  |
| 22  | Country              | in list of countries in right format                    | Validity     | Warning  |

### SQLite quality check scripts
- `sql/check_02_invoice_format.sql`
- `sql/check_03_invoice_stockcode_unique.sql`
- `sql/check_04_credit_quantity_sign.sql`
- `sql/check_06_stockcode_range.sql`
- `sql/check_22_country_reference.sql`


