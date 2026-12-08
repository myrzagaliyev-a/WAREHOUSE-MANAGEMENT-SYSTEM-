INSERT INTO employees (full_name, position, phone) VALUES
('Асхат Нұрлан', 'Менеджер', '+77011111111'),
('Айгүл Серік', 'Кладовщик', '+77022222222');

INSERT INTO warehouses (name, address, manager_id) VALUES
('Орталық қойма', 'Алматы, Райымбек 100', 1),
('Филиал қойма', 'Астана, Сарыарка 5', 1);

INSERT INTO warehouse_locations (warehouse_id, code) VALUES
(1, 'A-01-01'), (1, 'A-01-02'), (2, 'B-01-01');

INSERT INTO categories (name) VALUES ('Электроника'), ('Азық-түлік');

INSERT INTO suppliers (name, phone, email) VALUES
('TechSupply', '+77031111111', 'tech@mail.kz'),
('FoodTrade', '+77032222222', 'food@mail.kz');

INSERT INTO products (sku, name, category_id, unit_price, min_stock) VALUES
('EL-001', 'Ноутбук', 1, 350000, 5),
('EL-002', 'Тышқан', 1, 5000, 20),
('FD-001', 'Күріш 25кг', 2, 12000, 30);

INSERT INTO warehouse_stock (warehouse_id, location_id, product_id, quantity) VALUES
(1, 1, 1, 3),
(1, 2, 2, 50),
(2, 3, 3, 100);

INSERT INTO purchase_orders (supplier_id, order_date, expected_date, status) VALUES
(1, '2026-11-01', '2026-11-05', 'received'),
(2, '2026-11-02', '2026-11-04', 'received');

INSERT INTO purchase_order_items (po_id, product_id, quantity, unit_price) VALUES
(1, 1, 10, 340000),
(2, 3, 100, 11500);

INSERT INTO goods_receipts (po_id, warehouse_id, receipt_date, employee_id) VALUES
(1, 1, '2026-11-08', 2),
(2, 2, '2026-11-04', 2);

INSERT INTO goods_receipt_items (receipt_id, product_id, quantity) VALUES
(1, 1, 10),
(2, 3, 100);

INSERT INTO stock_movements (product_id, warehouse_id, movement_type, quantity, movement_date, employee_id) VALUES
(1, 1, 'receipt', 10, '2026-11-08', 2),
(3, 2, 'receipt', 100, '2026-11-04', 2),
(2, 1, 'receipt', 50, '2026-06-01', 2);