-- SQLite review edition: ENUM domains represented by CHECK constraints.
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Company (company_id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT(20) NOT NULL, tax_id TEXT(11) UNIQUE NOT NULL, foundation_date DATE);

CREATE TABLE IF NOT EXISTS Suppliers (supplier_id INTEGER PRIMARY KEY AUTOINCREMENT, company_id INTEGER, name TEXT(50) NOT NULL, address TEXT(100), phone TEXT(50), email TEXT(100), country TEXT(100), FOREIGN KEY (company_id) REFERENCES Company (company_id) ON DELETE CASCADE);

CREATE TABLE IF NOT EXISTS Categories (category_id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT(100) NOT NULL);

CREATE TABLE IF NOT EXISTS Products (product_id INTEGER PRIMARY KEY AUTOINCREMENT, company_id INTEGER, category_id INTEGER, name TEXT(100) NOT NULL, brand TEXT(100) NOT NULL, model TEXT(100), weight REAL(10, 2), height REAL(10, 2), width REAL(10, 2), depth REAL(10, 2), voltage REAL(10, 2), amperage REAL(10, 2), watts REAL(10, 2), color TEXT(50), material TEXT(50), cable_thickness REAL(10, 2), terminals TEXT(100), price REAL(10, 2) NOT NULL, ean TEXT(13) UNIQUE NOT NULL, supplier_id INTEGER, FOREIGN KEY (company_id) REFERENCES Company (company_id) ON DELETE CASCADE, FOREIGN KEY (supplier_id) REFERENCES Suppliers (supplier_id) ON DELETE SET NULL, FOREIGN KEY (category_id) REFERENCES Categories (category_id) ON DELETE SET NULL);

CREATE TABLE IF NOT EXISTS Inventory (inventory_id INTEGER PRIMARY KEY AUTOINCREMENT, product_id INTEGER, stock INTEGER NOT NULL, update_date DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (product_id) REFERENCES Products (product_id) ON DELETE CASCADE);

CREATE TABLE IF NOT EXISTS Customers (customer_id INTEGER PRIMARY KEY AUTOINCREMENT, company_id INTEGER, document_type TEXT CHECK (document_type IN ('DNI', 'RUC')) NOT NULL, document_number TEXT(20) NOT NULL UNIQUE, name TEXT(255) NOT NULL, address TEXT(255), district TEXT(100), province TEXT(100), country TEXT(100), contact_name TEXT(255), contact_email TEXT(100), contact_phone TEXT(50), FOREIGN KEY (company_id) REFERENCES Company (company_id) ON DELETE CASCADE);

CREATE TABLE IF NOT EXISTS Sales (sale_id INTEGER PRIMARY KEY AUTOINCREMENT, company_id INTEGER, customer_id INTEGER, sale_date DATETIME DEFAULT CURRENT_TIMESTAMP, total REAL(10, 2) NOT NULL, payment_status TEXT CHECK (payment_status IN ('pending', 'partial', 'complete')) DEFAULT 'pending', FOREIGN KEY (company_id) REFERENCES Company (company_id) ON DELETE CASCADE, FOREIGN KEY (customer_id) REFERENCES Customers (customer_id) ON DELETE CASCADE);

CREATE TABLE IF NOT EXISTS Sales_Details (detail_id INTEGER PRIMARY KEY AUTOINCREMENT, sale_id INTEGER, product_id INTEGER, quantity INTEGER NOT NULL, unit_price REAL(10, 2) NOT NULL, subtotal REAL(10, 2) NOT NULL, FOREIGN KEY (sale_id) REFERENCES Sales (sale_id) ON DELETE CASCADE, FOREIGN KEY (product_id) REFERENCES Products (product_id) ON DELETE CASCADE);

CREATE TABLE IF NOT EXISTS Payments (payment_id INTEGER PRIMARY KEY AUTOINCREMENT, sale_id INTEGER, amount_paid REAL(10, 2) NULL, payment_method TEXT(50) NULL, payment_date DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (sale_id) REFERENCES Sales (sale_id) ON DELETE CASCADE);

CREATE TABLE IF NOT EXISTS Employees (employee_id INTEGER PRIMARY KEY AUTOINCREMENT, company_id INTEGER, name TEXT(255) NOT NULL, position TEXT(100), salary REAL(10, 2), hire_date DATE, FOREIGN KEY (company_id) REFERENCES Company (company_id) ON DELETE CASCADE);
