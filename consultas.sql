-- 1. ¿Qué clientes viven en Luque?
SELECT nombre, ciudad FROM clientes WHERE ciudad = 'Luque' ORDER BY nombre;

-- 2. ¿Qué se vendió, a quién y por cuánto?
SELECT v.id AS venta, v.fecha, c.nombre AS cliente, p.nombre AS producto,
       d.cantidad, d.precio_unitario, d.cantidad * d.precio_unitario AS subtotal
FROM ventas AS v
JOIN clientes AS c ON c.id = v.cliente_id
JOIN detalle_venta AS d ON d.venta_id = v.id
JOIN productos AS p ON p.id = d.producto_id
ORDER BY v.id, p.nombre;

-- 3. ¿Cuánto se vendió en cada venta?
SELECT v.id AS venta, c.nombre AS cliente, SUM(d.cantidad * d.precio_unitario) AS total
FROM ventas AS v
JOIN clientes AS c ON c.id = v.cliente_id
JOIN detalle_venta AS d ON d.venta_id = v.id
GROUP BY v.id, c.nombre
ORDER BY total DESC;

-- 4. ¿Cuántas unidades se vendieron por producto, incluso si no tuvo ventas?
SELECT p.nombre, COALESCE(SUM(d.cantidad), 0) AS unidades
FROM productos AS p LEFT JOIN detalle_venta AS d ON d.producto_id = p.id
GROUP BY p.id, p.nombre ORDER BY unidades DESC;

-- 5. ¿Qué clientes gastaron más de 150.000 guaraníes?
SELECT c.nombre, SUM(d.cantidad * d.precio_unitario) AS total
FROM clientes AS c JOIN ventas AS v ON v.cliente_id = c.id
JOIN detalle_venta AS d ON d.venta_id = v.id
GROUP BY c.id, c.nombre HAVING SUM(d.cantidad * d.precio_unitario) > 150000;
