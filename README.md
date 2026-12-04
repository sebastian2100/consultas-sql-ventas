# Consultas SQL: ventas de ejemplo

Base ficticia de clientes, productos, ventas y detalle de ventas. Incluye consultas sobre filtros, JOIN, LEFT JOIN, SUM, GROUP BY y HAVING. Los montos están en guaraníes.

## Cómo probar con SQLite
1. Abrí SQLite o un programa compatible como DB Browser for SQLite.
2. Creá una base de datos vacía y ejecutá el contenido de `datos.sql` una sola vez.
3. Ejecutá las consultas de `consultas.sql`, una por una.
4. En la consulta de totales, la venta 1 debe sumar 190.000, la 2 suma 120.000 y la 3 suma 50.000.

El precio en el detalle conserva el precio de la venta aunque cambie el precio actual del producto. Estos scripts están pensados para SQLite; otros motores pueden requerir ajustes.

Proyecto de aprendizaje preparado con ayuda de IA. Revisá y comprendé las consultas antes de presentarlo.
