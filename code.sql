-- 1. Барлық тауарлар
SELECT * FROM products;

-- 2. Бағасы 10000-нан жоғары тауарлар
SELECT name, unit_price FROM products WHERE unit_price > 10000 ORDER BY unit_price DESC;

-- 3. Әр қоймадағы жалпы қалдық саны
SELECT warehouse_id, SUM(quantity) AS total_qty
FROM warehouse_stock
GROUP BY warehouse_id;

-- ===== JOIN =====

-- 4. Қоймадағы тауарлар (атауы, қойма, қалдық)
SELECT w.name AS warehouse, p.name AS product, ws.quantity
FROM warehouse_stock ws
JOIN warehouses w ON w.warehouse_id = ws.warehouse_id
JOIN products p   ON p.product_id   = ws.product_id;

-- 5. Минималды қалдықтан төмен тауарлар (авто-бақылау)
SELECT w.name AS warehouse, p.name AS product, ws.quantity, p.min_stock
FROM warehouse_stock ws
JOIN products p   ON p.product_id   = ws.product_id
JOIN warehouses w ON w.warehouse_id = ws.warehouse_id
WHERE ws.quantity < p.min_stock;

-- 6. Қоймадағы тауарлардың жалпы капиталдануы
SELECT w.name AS warehouse, SUM(ws.quantity * p.unit_price) AS capitalization
FROM warehouse_stock ws
JOIN products p   ON p.product_id   = ws.product_id
JOIN warehouses w ON w.warehouse_id = ws.warehouse_id
GROUP BY w.name;

-- 7. Баяу қозғалатын тауарлар (deadstock): 90 күннен бері қозғалыс жоқ
SELECT p.name, ws.quantity, MAX(sm.movement_date) AS last_movement
FROM warehouse_stock ws
JOIN products p ON p.product_id = ws.product_id
LEFT JOIN stock_movements sm ON sm.product_id = ws.product_id
GROUP BY p.name, ws.quantity
HAVING MAX(sm.movement_date) < NOW() - INTERVAL '90 days'
    OR MAX(sm.movement_date) IS NULL;

-- 8. Жеткізушілер рейтингі (тапсырыс саны және кешігу)
SELECT s.name AS supplier,
       COUNT(po.po_id) AS orders_count,
       AVG(gr.receipt_date - po.expected_date) AS avg_delay_days
FROM suppliers s
JOIN purchase_orders po ON po.supplier_id = s.supplier_id
JOIN goods_receipts gr  ON gr.po_id = po.po_id
GROUP BY s.name
ORDER BY avg_delay_days ASC;
