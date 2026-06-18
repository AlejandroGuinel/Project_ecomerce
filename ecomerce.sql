-- =====================================================
-- PROYECTO: BASE DE DATOS E-COMMERCE
-- Autor: Alejandro
-- =====================================================

CREATE DATABASE ecommerce;
USE ecommerce;

-- ==========================================
-- TABLA USUARIOS
-- ==========================================
CREATE TABLE usuarios (
id_usuario INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
apellido VARCHAR(100) NOT NULL,
email VARCHAR(150) UNIQUE NOT NULL,
contrasena VARCHAR(255) NOT NULL,
telefono VARCHAR(20),
fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
estado ENUM('activo','inactivo') DEFAULT 'activo'
);

-- ==========================================
-- TABLA DIRECCIONES
-- ==========================================
CREATE TABLE direcciones (
id_direccion INT AUTO_INCREMENT PRIMARY KEY,
id_usuario INT NOT NULL,
calle VARCHAR(150) NOT NULL,
numero VARCHAR(20),
ciudad VARCHAR(100),
region VARCHAR(100),
codigo_postal VARCHAR(20),
tipo_direccion ENUM('casa','trabajo','otro'),
FOREIGN KEY (id_usuario)
REFERENCES usuarios(id_usuario)
);

-- ==========================================
-- TABLA CATEGORIAS
-- ==========================================
CREATE TABLE categorias (
id_categoria INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
descripcion TEXT
);

-- ==========================================
-- TABLA PRODUCTOS
-- ==========================================
CREATE TABLE productos (
id_producto INT AUTO_INCREMENT PRIMARY KEY,
id_categoria INT NOT NULL,
nombre VARCHAR(150) NOT NULL,
descripcion TEXT,
precio DECIMAL(10,2) NOT NULL,
stock INT DEFAULT 0,
sku VARCHAR(50) UNIQUE NOT NULL,
estado ENUM('activo','inactivo') DEFAULT 'activo',
fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (id_categoria)
REFERENCES categorias(id_categoria)
);

-- ==========================================
-- TABLA PROVEEDORES
-- ==========================================
CREATE TABLE proveedores (
id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(150) NOT NULL,
contacto VARCHAR(100),
telefono VARCHAR(20),
email VARCHAR(150),
direccion VARCHAR(255)
);

-- ==========================================
-- TABLA PRODUCTO_PROVEEDOR
-- ==========================================
CREATE TABLE producto_proveedor (
id_producto INT,
id_proveedor INT,
costo_compra DECIMAL(10,2),
PRIMARY KEY (id_producto, id_proveedor),
FOREIGN KEY (id_producto)
REFERENCES productos(id_producto),
FOREIGN KEY (id_proveedor)
REFERENCES proveedores(id_proveedor)
);

-- ==========================================
-- TABLA PEDIDOS
-- ==========================================
CREATE TABLE pedidos (
id_pedido INT AUTO_INCREMENT PRIMARY KEY,
id_usuario INT NOT NULL,
fecha_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
total DECIMAL(10,2) DEFAULT 0,
estado ENUM(
'pendiente',
'pagado',
'preparacion',
'enviado',
'entregado',
'cancelado'
) DEFAULT 'pendiente',
FOREIGN KEY (id_usuario)
REFERENCES usuarios(id_usuario)
);

-- ==========================================
-- TABLA DETALLE_PEDIDO
-- ==========================================
CREATE TABLE detalle_pedido (
id_detalle INT AUTO_INCREMENT PRIMARY KEY,
id_pedido INT NOT NULL,
id_producto INT NOT NULL,
cantidad INT NOT NULL,
precio_unitario DECIMAL(10,2) NOT NULL,
subtotal DECIMAL(10,2) NOT NULL,
FOREIGN KEY (id_pedido)
REFERENCES pedidos(id_pedido),
FOREIGN KEY (id_producto)
REFERENCES productos(id_producto)
);

-- ==========================================
-- TABLA METODOS_PAGO
-- ==========================================
CREATE TABLE metodos_pago (
id_metodo INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL
);

-- ==========================================
-- TABLA PAGOS
-- ==========================================
CREATE TABLE pagos (
id_pago INT AUTO_INCREMENT PRIMARY KEY,
id_pedido INT NOT NULL,
id_metodo INT NOT NULL,
monto DECIMAL(10,2) NOT NULL,
fecha_pago DATETIME DEFAULT CURRENT_TIMESTAMP,
estado_pago ENUM(
'pendiente',
'aprobado',
'rechazado'
) DEFAULT 'pendiente',
FOREIGN KEY (id_pedido)
REFERENCES pedidos(id_pedido),
FOREIGN KEY (id_metodo)
REFERENCES metodos_pago(id_metodo)
);

-- ==========================================
-- TABLA ENVIOS
-- ==========================================
CREATE TABLE envios (
id_envio INT AUTO_INCREMENT PRIMARY KEY,
id_pedido INT NOT NULL,
id_direccion INT NOT NULL,
empresa_transporte VARCHAR(100),
numero_seguimiento VARCHAR(100),
fecha_envio DATETIME,
fecha_entrega DATETIME,
estado_envio ENUM(
'pendiente',
'preparando',
'en_transito',
'entregado'
) DEFAULT 'pendiente',
FOREIGN KEY (id_pedido)
REFERENCES pedidos(id_pedido),
FOREIGN KEY (id_direccion)
REFERENCES direcciones(id_direccion)
);


