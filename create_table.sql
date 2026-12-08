CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    position    VARCHAR(50),
    phone       VARCHAR(20)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    address      VARCHAR(200),
    manager_id   INT REFERENCES employees(employee_id)
);

CREATE TABLE warehouse_locations (
    location_id  SERIAL PRIMARY KEY,
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    code         VARCHAR(20) NOT NULL   -- напр. A-01-03
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    phone       VARCHAR(20),
    email       VARCHAR(100)
);

CREATE TABLE products (
    product_id  SERIAL PRIMARY KEY,
    sku         VARCHAR(30) UNIQUE NOT NULL,
    name        VARCHAR(150) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price  NUMERIC(12,2) NOT NULL,
    min_stock   INT NOT NULL DEFAULT 0
);

CREATE TABLE warehouse_stock (
    stock_id     SERIAL PRIMARY KEY,
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    location_id  INT REFERENCES warehouse_locations(location_id),
    product_id   INT NOT NULL REFERENCES products(product_id),
    quantity     INT NOT NULL DEFAULT 0
);

CREATE TABLE stock_movements (
    movement_id   SERIAL PRIMARY KEY,
    product_id    INT NOT NULL REFERENCES products(product_id),
    warehouse_id  INT NOT NULL REFERENCES warehouses(warehouse_id),
    movement_type VARCHAR(20) NOT NULL,   -- receipt / transfer_in / transfer_out / adjustment
    quantity      INT NOT NULL,
    movement_date TIMESTAMP NOT NULL DEFAULT NOW(),
    employee_id   INT REFERENCES employees(employee_id)
);

CREATE TABLE purchase_orders (
    po_id       SERIAL PRIMARY KEY,
    supplier_id INT NOT NULL REFERENCES suppliers(supplier_id),
    order_date  DATE NOT NULL,
    expected_date DATE,
    status      VARCHAR(20) DEFAULT 'open'
);

CREATE TABLE purchase_order_items (
    po_item_id SERIAL PRIMARY KEY,
    po_id      INT NOT NULL REFERENCES purchase_orders(po_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity   INT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL
);

CREATE TABLE goods_receipts (
    receipt_id   SERIAL PRIMARY KEY,
    po_id        INT NOT NULL REFERENCES purchase_orders(po_id),
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    receipt_date DATE NOT NULL,
    employee_id  INT REFERENCES employees(employee_id)
);

CREATE TABLE goods_receipt_items (
    receipt_item_id SERIAL PRIMARY KEY,
    receipt_id      INT NOT NULL REFERENCES goods_receipts(receipt_id),
    product_id      INT NOT NULL REFERENCES products(product_id),
    quantity        INT NOT NULL
);

CREATE TABLE stock_transfers (
    transfer_id       SERIAL PRIMARY KEY,
    from_warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    to_warehouse_id   INT NOT NULL REFERENCES warehouses(warehouse_id),
    transfer_date     DATE NOT NULL,
    employee_id       INT REFERENCES employees(employee_id)
);

CREATE TABLE stock_transfer_items (
    transfer_item_id SERIAL PRIMARY KEY,
    transfer_id      INT NOT NULL REFERENCES stock_transfers(transfer_id),
    product_id       INT NOT NULL REFERENCES products(product_id),
    quantity         INT NOT NULL
);

CREATE TABLE inventory_checks (
    check_id       SERIAL PRIMARY KEY,
    warehouse_id   INT NOT NULL REFERENCES warehouses(warehouse_id),
    product_id     INT NOT NULL REFERENCES products(product_id),
    check_date     DATE NOT NULL,
    system_qty     INT NOT NULL,
    actual_qty     INT NOT NULL,
    employee_id    INT REFERENCES employees(employee_id)
);