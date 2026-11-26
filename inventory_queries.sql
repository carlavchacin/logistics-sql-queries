-- 1. Identify low-stock items below reorder threshold
SELECT
sku,
item_name,
category,
quantity_on_hand,
reorder_level
FROM inventory_items
WHERE quantity_on_hand < reorder_level
ORDER BY quantity_on_hand ASC;

-- 2. Calculate inventory discrepancy rate by warehouse zone
SELECT
warehouse_zone,
COUNT(sku) AS total_items_counted,
SUM(ABS(system_qty - physical_qty)) AS total_variance,
ROUND(
(SUM(CASE WHEN system_qty = physical_qty THEN 1 ELSE 0 END) * 100.0) / COUNT(sku),
2
) AS accuracy_percentage
FROM cycle_counts
GROUP BY warehouse_zone
ORDER BY accuracy_percentage ASC;
