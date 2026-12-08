-- Portfolio refinements: customer IDs, explicit data grain and payment pre-aggregation.

-- name: customer_invoice_summary
SELECT c.customer_id, c.name AS customer_name,
       COUNT(s.sale_id) AS invoice_count,
       SUM(s.total) AS recorded_invoice_value
FROM Customers AS c
JOIN Sales AS s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY recorded_invoice_value DESC, c.customer_id;

-- name: product_demand
SELECT p.product_id, p.name AS product_name, c.name AS category,
       SUM(sd.quantity) AS units_sold,
       SUM(sd.subtotal) AS recorded_line_value
FROM Sales_Details AS sd
JOIN Products AS p ON p.product_id = sd.product_id
JOIN Categories AS c ON c.category_id = p.category_id
GROUP BY p.product_id, p.name, c.category_id, c.name
ORDER BY units_sold DESC, p.product_id;

-- name: category_demand
SELECT c.category_id, c.name AS category,
       COUNT(*) AS sale_lines, SUM(sd.quantity) AS units_sold,
       SUM(sd.subtotal) AS recorded_line_value
FROM Sales_Details AS sd
JOIN Products AS p ON p.product_id = sd.product_id
JOIN Categories AS c ON c.category_id = p.category_id
GROUP BY c.category_id, c.name
ORDER BY units_sold DESC, c.category_id;

-- name: inventory_snapshot
SELECT p.product_id, p.name AS product_name, i.stock, i.update_date,
       CASE WHEN i.stock < 40 THEN 'review' ELSE 'above_example_threshold' END AS review_flag
FROM Products AS p
JOIN Inventory AS i ON i.product_id = p.product_id
ORDER BY i.stock, p.product_id;

-- name: customer_features
SELECT c.customer_id, c.name AS customer_name,
       COUNT(s.sale_id) AS invoice_count,
       SUM(s.total) AS recorded_invoice_value,
       MAX(s.sale_date) AS last_recorded_sale
FROM Customers AS c
JOIN Sales AS s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY recorded_invoice_value DESC, c.customer_id;

-- name: monthly_demand_features
SELECT p.product_id, p.name AS product_name,
       YEAR(s.sale_date) AS sale_year, MONTH(s.sale_date) AS sale_month,
       SUM(sd.quantity) AS units_sold
FROM Sales_Details AS sd
JOIN Products AS p ON p.product_id = sd.product_id
JOIN Sales AS s ON s.sale_id = sd.sale_id
GROUP BY p.product_id, p.name, YEAR(s.sale_date), MONTH(s.sale_date)
ORDER BY sale_year, sale_month, p.product_id;

-- name: payment_reconciliation
WITH payment_totals AS (
    SELECT sale_id, SUM(COALESCE(amount_paid, 0)) AS paid_amount
    FROM Payments
    GROUP BY sale_id
)
SELECT s.sale_id, s.customer_id, s.total AS recorded_invoice_value,
       COALESCE(p.paid_amount, 0) AS paid_amount,
       s.total - COALESCE(p.paid_amount, 0) AS recorded_balance,
       s.payment_status AS declared_status,
       CASE WHEN COALESCE(p.paid_amount, 0) <= 0 THEN 'pending'
            WHEN p.paid_amount < s.total THEN 'partial'
            WHEN p.paid_amount = s.total THEN 'complete'
            ELSE 'overpaid' END AS derived_status
FROM Sales AS s
LEFT JOIN payment_totals AS p ON p.sale_id = s.sale_id
ORDER BY s.sale_id;

-- name: invoice_line_reconciliation
SELECT s.sale_id, s.total AS recorded_invoice_value,
       SUM(sd.subtotal) AS recorded_line_value,
       s.total - SUM(sd.subtotal) AS header_line_difference
FROM Sales AS s
JOIN Sales_Details AS sd ON sd.sale_id = s.sale_id
GROUP BY s.sale_id, s.total
ORDER BY s.sale_id;

-- name: recorded_payments_by_month
SELECT YEAR(payment_date) AS payment_year,
       MONTH(payment_date) AS payment_month,
       COUNT(*) AS payment_records,
       SUM(amount_paid) AS recorded_paid_amount
FROM Payments
WHERE payment_date IS NOT NULL
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY payment_year, payment_month;
