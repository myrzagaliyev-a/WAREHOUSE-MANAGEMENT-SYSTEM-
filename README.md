# Warehouse Management System

База данных центрального склада дистрибьюторской компании (Case 11).

## Описание

Проект на SQL (PostgreSQL). Хранит информацию о складах, товарах, поставщиках, остатках и движении товаров.

## Таблицы

- `employees` — сотрудники
- `warehouses` — склады
- `warehouse_locations` — места хранения
- `categories` — категории товаров
- `suppliers` — поставщики
- `products` — товары
- `warehouse_stock` — остатки на складах
- `stock_movements` — движение товаров
- `purchase_orders` — заказы поставщикам
- `purchase_order_items` — товары в заказах
- `goods_receipts` — приёмка товаров
- `goods_receipt_items` — товары в приёмке
- `stock_transfers` — перемещения между складами
- `stock_transfer_items` — товары в перемещении
- `inventory_checks` — инвентаризация

## Что умеет

- Приёмка товаров
- Перемещение между складами
- Инвентаризация
- Контроль минимального остатка

## Отчёты

- Общая капитализация товаров на складе
- Медленно движущиеся товары (deadstock)
- Рейтинг поставщиков

## Как запустить

1. Установить PostgreSQL
2. Создать базу данных:
   ```sql
   CREATE DATABASE warehouse;
   ```
3. Выполнить файл:
   ```bash
   psql -d warehouse -f warehouse_easy.sql
   ```

## Файлы

- `warehouse_easy.sql` — таблицы, данные и запросы
