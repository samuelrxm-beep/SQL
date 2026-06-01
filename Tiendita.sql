create database Tiendita;
Create table productos(
	id_producto INT primary Key auto_increment,
    nombre_producto varchar (50),
    descripcion_producto varchar (200),
    precio_venta_producto Decimal (18),				
    activo_producto boolean 
);
use tiendita;
Select * From productos; -- READ (leer)

insert into productos (nombre_producto, descripcion_producto, precio_venta_producto, activo_producto) 
values("Colgate", "Crema dental blanqueadora", 4500, 1); -- Create (crear)

insert into productos (nombre_producto, descripcion_producto, precio_venta_producto, activo_producto) 
values 
("Aceite", "Aceite vegetal de cocina", 7500, 1),
("Café", "Café Sello Rojo (250g)", 6200, 1),
("Huevo", "Huevo AA Blanco C/U", 500, 1),
("Leche", "Leche entrea Colanta 1L", 4200, 1),
("Coca-Cola", "Bebida Gaseosa 3L", 7000, 1),
("Jabón Rey", "Barra de jabón azul", 2800, 1),
("Supercoco", "Caramelo de coco", 300, 1),
("Bombón", "Chupeta con centro de chicle", 600, 1),
("Gillete", "Espua de afeitar", 2000, 1),
("Loción", "Loción Corporal", 15000, 1); -- Create (crear masivo)

update productos
Set precio_venta_producto = 18000
where id_producto = 14; -- update (Actualizar o editar por ID)

Delete from productos
where id_producto = 13;

Create table proveedores(
	id_proveedor int primary key auto_increment,
    nombre_proveedor varchar (150),
    telefono_proveedor varchar (50),
    correo_proveedor varchar (100),
    direccion_proveedor varchar (200),
    activo_proveedor boolean
);

use tiendita;
select * from proveedores;

insert into proveedores (nombre_proveedor, telefono_proveedor, correo_proveedor, direccion_proveedor, activo_proveedor) 
values
("Harinera Valle", 3121016259, "harinera02@gmail.com", "cra 1 A #47-20 cali", 1),
("Distribuidora ABC ", 3123416259, "distriABC@gmail.com", "cra 20 #12-10 palmira", 1),
("DistriBebidas", 3021085259, "distribebidas@gmail.com", "cra 8 #24-05 ´palmira", 1),
("DulceriaMaria", 3001256263, "DulceriaMaria@gmail.com", "calle 15 #120-15 Yumbo", 1);

update proveedores Set telefono_proveedor = "3121016259" where id_proveedor = 2;
update proveedores Set telefono_proveedor = "3123416259" where id_proveedor = 3;
update proveedores Set telefono_proveedor = "3021085259" where id_proveedor = 4;
update proveedores Set telefono_proveedor = "3001256263" where id_proveedor = 5;
    