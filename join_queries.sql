-- DBMS Group Project: Inventory and Stock Management System
-- Group 8 | Database: MySQL
-- JOIN-related queries from the project report
-- Tables: Category, Supplier, Product, Purchase, PurchaseDetail, Sale, SaleDetail

USE inventory_db;

-- Q4. Products per category (LEFT JOIN)
-- Shows every category, including categories with zero products.
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM Category c
LEFT JOIN Product p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name;


-- Q5. Categories with more than 3 products (INNER JOIN)
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM Category c
JOIN Product p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(p.product_id) > 3;


-- Q6. Products with their category names (INNER JOIN)
SELECT p.product_id, p.product_name, c.category_name, p.price
FROM Product p
INNER JOIN Category c ON c.category_id = p.category_id;


-- Q7. Units sold per product, including unsold products (LEFT JOIN)
-- COALESCE displays 0 when a product has no matching sale-detail row.
SELECT p.product_id, p.product_name, COALESCE(SUM(d.quantity), 0) AS units_sold
FROM Product p
LEFT JOIN SaleDetail d ON d.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold, p.product_id;


-- Q8. Purchases per supplier, including suppliers with none (RIGHT JOIN)
SELECT s.supplier_id, s.supplier_name, COUNT(pu.purchase_id) AS purchases_made
FROM Purchase pu
RIGHT JOIN Supplier s ON s.supplier_id = pu.supplier_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY s.supplier_id;


-- Q9. Invoice for sale 1 (multi-table JOIN)
SELECT s.sale_id, s.customer_name, s.sale_date,
       p.product_name, c.category_name,
       d.quantity, d.unit_price,
       d.quantity * d.unit_price AS line_total
FROM Sale s
JOIN SaleDetail d ON d.sale_id = s.sale_id
JOIN Product p ON p.product_id = d.product_id
JOIN Category c ON c.category_id = p.category_id
WHERE s.sale_id = 1;


-- Q10. Purchase history of one supplier (multiple JOINs)
-- Supplier 1 is TechSource Ltd in the project's sample data.
SELECT su.supplier_name, pu.purchase_id, pu.purchase_date,
       p.product_name, d.quantity, d.unit_cost,
       d.quantity * d.unit_cost AS line_total
FROM Supplier su
JOIN Purchase pu      ON pu.supplier_id = su.supplier_id
JOIN PurchaseDetail d ON d.purchase_id = pu.purchase_id
JOIN Product p        ON p.product_id = d.product_id
WHERE su.supplier_id = 1
ORDER BY pu.purchase_date;


-- Q11. Products with low stock (INNER JOIN)
SELECT p.product_id, p.product_name, c.category_name, p.stock_quantity
FROM Product p
JOIN Category c ON c.category_id = p.category_id
WHERE p.stock_quantity <= 20
ORDER BY p.stock_quantity;


-- Q16. Product-wise inventory report (JOIN + two LEFT JOINs)
-- Shows purchased quantity, sold quantity and current stock for every product.
SELECT p.product_id, p.product_name, c.category_name,
       COALESCE(pu.qty, 0) AS total_purchased,
       COALESCE(sa.qty, 0) AS total_sold,
       p.stock_quantity AS current_stock
FROM Product p
JOIN Category c ON c.category_id = p.category_id
LEFT JOIN (
    SELECT product_id, SUM(quantity) AS qty
    FROM PurchaseDetail
    GROUP BY product_id
) pu ON pu.product_id = p.product_id
LEFT JOIN (
    SELECT product_id, SUM(quantity) AS qty
    FROM SaleDetail
    GROUP BY product_id
) sa ON sa.product_id = p.product_id
ORDER BY p.product_id;
