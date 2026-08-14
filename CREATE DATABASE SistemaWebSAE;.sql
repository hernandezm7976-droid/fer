CREATE DATABASE SistemaWebSAE;
USE SistemaWebSAE;
CREATE TABLE Rol(
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion VARCHAR(200)
);
CREATE TABLE Usuario(
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    telefono VARCHAR(20),
    id_rol INT,
    estado ENUM('Activo','Inactivo') DEFAULT 'Activo',
    FOREIGN KEY(id_rol) REFERENCES Rol(id_rol)
);
CREATE TABLE Categoria(
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT
);
CREATE TABLE Producto(
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT,
    nombre VARCHAR(150),
    descripcion TEXT,
    precio DECIMAL(10,2),
    stock_minimo INT,
    stock_maximo INT,
    estado ENUM('Activo','Inactivo') DEFAULT 'Activo',
    imagen VARCHAR(255),
    video VARCHAR(255),
    FOREIGN KEY(id_categoria) REFERENCES Categoria(id_categoria)
);
CREATE TABLE Inventario(
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT,
    existencias INT,
    ultima_actualizacion DATETIME,
    FOREIGN KEY(id_producto) REFERENCES Producto(id_producto)
);
CREATE TABLE MovimientoInventario(
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT,
    tipo ENUM('Entrada','Salida'),
    cantidad INT,
    fecha DATETIME,
    observaciones TEXT,
    FOREIGN KEY(id_producto) REFERENCES Producto(id_producto)
);
CREATE TABLE Prospecto(
    id_prospecto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    empresa VARCHAR(100),
    producto_interes INT,
    fecha_registro DATE,
    estado ENUM('Nuevo','Seguimiento','Cliente') DEFAULT 'Nuevo',
    FOREIGN KEY(producto_interes) REFERENCES Producto(id_producto)
);
CREATE TABLE Venta(
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_prospecto INT,
    fecha DATE,
    tipo_pago ENUM('Contado','Credito'),
    subtotal DECIMAL(10,2),
    descuento DECIMAL(10,2),
    total DECIMAL(10,2),
    FOREIGN KEY(id_prospecto) REFERENCES Prospecto(id_prospecto)
);
CREATE TABLE Pedido(
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT,
    fecha_pedido DATE,
    fecha_entrega DATE,
    estado ENUM(
        'Pendiente',
        'En Producción',
        'Listo',
        'Enviado',
        'Entregado',
        'Cancelado'
    ),
    observaciones TEXT,
    FOREIGN KEY(id_venta) REFERENCES Venta(id_venta)
);
CREATE TABLE DetallePedido(
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    precio DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY(id_pedido) REFERENCES Pedido(id_pedido),
    FOREIGN KEY(id_producto) REFERENCES Producto(id_producto)
);
CREATE TABLE Proveedor(
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    contacto VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(200),
    evaluacion VARCHAR(100)
);
CREATE TABLE Compra(
    id_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_proveedor INT,
    fecha DATE,
    total DECIMAL(10,2),
    estado ENUM('Pendiente','Recibida','Cancelada'),
    FOREIGN KEY(id_proveedor) REFERENCES Proveedor(id_proveedor)
);
CREATE TABLE DetalleCompra(
    id_detalle_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_compra INT,
    id_producto INT,
    cantidad INT,
    costo DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY(id_compra) REFERENCES Compra(id_compra),
    FOREIGN KEY(id_producto) REFERENCES Producto(id_producto)
);
CREATE TABLE Factura(
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT UNIQUE,
    folio VARCHAR(50),
    fecha DATE,
    total DECIMAL(10,2),
    estado ENUM('Emitida','Cancelada'),
    FOREIGN KEY(id_venta) REFERENCES Venta(id_venta)
);
CREATE TABLE CuentaCobrar(
    id_cuenta INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT UNIQUE,
    saldo DECIMAL(10,2),
    fecha_vencimiento DATE,
    estado ENUM('Pendiente','Pagado'),
    FOREIGN KEY(id_venta) REFERENCES Venta(id_venta)
);
CREATE TABLE Pago(
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_cuenta INT,
    fecha DATE,
    monto DECIMAL(10,2),
    metodo VARCHAR(50),
    FOREIGN KEY(id_cuenta) REFERENCES CuentaCobrar(id_cuenta)
);
CREATE TABLE LayoutSAE(
    id_layout INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT UNIQUE,
    archivo VARCHAR(255),
    fecha_generacion DATETIME,
    enviado BOOLEAN DEFAULT FALSE,
    FOREIGN KEY(id_pedido) REFERENCES Pedido(id_pedido)
);
CREATE TABLE Noticia(
    id_noticia INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150),
    contenido TEXT,
    fecha DATE,
    imagen VARCHAR(255)
);
CREATE TABLE Noticia(
    id_noticia INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150),
    contenido TEXT,
    fecha DATE,
    imagen VARCHAR(255)
);
CREATE TABLE Multimedia(
    id_multimedia INT AUTO_INCREMENT PRIMARY KEY,
    tipo ENUM('Video','Imagen','Documento'),
    titulo VARCHAR(150),
    archivo VARCHAR(255),
    fecha DATE
);
CREATE TABLE Contacto(
    id_contacto INT AUTO_INCREMENT PRIMARY KEY,
    departamento VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(200)
);
CREATE TABLE Bitacora(
    id_bitacora INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    accion VARCHAR(255),
    fecha DATETIME,
    FOREIGN KEY(id_usuario) REFERENCES Usuario(id_usuario)
);

