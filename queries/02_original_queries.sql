-- Original course SELECT statements, extracted from the second supplied SQL script.

-- name: products
SELECT * FROM Products;

-- name: employees
SELECT * FROM Employees;

-- name: sales_details
SELECT * FROM Sales_Details;

-- name: product_categories_suppliers
SELECT p.name AS Product, c.name AS Category, s.name AS Supplier
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
JOIN Suppliers s ON p.supplier_id = s.supplier_id;

-- name: customer_sales_by_name
SELECT c.name AS Customer, SUM(s.total) AS Total_Sales
FROM Sales s
JOIN Customers c ON s.customer_id = c.customer_id
GROUP BY c.name;

-- name: product_units
SELECT p.name AS Product, SUM(sd.quantity) AS Quantity_Sold
FROM Sales_Details sd
JOIN Products p ON sd.product_id = p.product_id
GROUP BY p.name
ORDER BY Quantity_Sold DESC;

-- name: average_salary
SELECT AVG(salary) AS Average_Salary
FROM Employees;

-- name: inventory
SELECT p.name AS Product, i.stock AS Stock
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id;

-- name: monthly_product_units
SELECT
    p.name AS Product,
    YEAR(s.sale_date) AS Year,
    MONTH(s.sale_date) AS Month,
    SUM(sd.quantity) AS Quantity_Sold
FROM
    Sales_Details sd
JOIN
    Products p ON sd.product_id = p.product_id
JOIN
    Sales s ON sd.sale_id = s.sale_id
GROUP BY
    p.name, YEAR(s.sale_date), MONTH(s.sale_date)
ORDER BY
    Year, Month, Quantity_Sold DESC;

-- name: customer_features_by_name
SELECT
    c.name AS Customer,
    COUNT(s.sale_id) AS Total_Transactions,
    SUM(s.total) AS Total_Spent,
    max(sale_date) AS Last_Sale
FROM
    Sales s
JOIN
    Customers c ON s.customer_id = c.customer_id
GROUP BY
    c.name
ORDER BY
    Total_Spent DESC;
