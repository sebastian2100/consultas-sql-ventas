-- Base de ejemplo para SQLite. Datos ficticios.
PRAGMA foreign_keys = ON;
CREATE TABLE clientes (id INTEGER PRIMARY KEY, nombre TEXT NOT NULL, ciudad TEXT NOT NULL);
CREATE TABLE productos (id INTEGER PRIMARY KEY, nombre TEXT NOT NULL, precio INTEGER NOT NULL CHECK(precio >= 0));
CREATE TABLE ventas (id INTEGER PRIMARY KEY, cliente_id INTEGER NOT NULL, fecha TEXT NOT NULL, FOREIGN KEY(cliente_id) REFERENCES clientes(id));
CREATE TABLE detalle_venta (venta_id INTEGER NOT NULL, producto_id INTEGER NOT NULL, cantidad INTEGER NOT NULL CHECK(cantidad > 0), precio_unitario INTEGER NOT NULL CHECK(precio_unitario >= 0), FOREIGN KEY(venta_id) REFERENCES ventas(id), FOREIGN KEY(producto_id) REFERENCES productos(id));
INSERT INTO clientes VALUES (1,'Ana López','Asunción'),(2,'Luis Vera','Luque'),(3,'Marta Rojas','Luque');
INSERT INTO productos VALUES (1,'Teclado',90000),(2,'Mouse',50000),(3,'Auriculares',120000);
INSERT INTO ventas VALUES (1,1,'2026-11-01'),(2,2,'2026-11-02'),(3,1,'2026-11-05');
INSERT INTO detalle_venta VALUES (1,1,1,90000),(1,2,2,50000),(2,3,1,120000),(3,2,1,50000);
