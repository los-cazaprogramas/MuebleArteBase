CREATE DATABASE IF NOT EXISTS `mueblearte_db`;
USE `mueblearte_db`;

CREATE TABLE IF NOT EXISTS `categorias` (
  `id_categoria` INT NOT NULL AUTO_INCREMENT,
  `nombre_categoria` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `colores` (
  `id_color` INT NOT NULL AUTO_INCREMENT,
  `nombre_color` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_color`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `materiales` (
  `id_material` INT NOT NULL AUTO_INCREMENT,
  `nombre_material` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_material`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `clientes` (
  `id_cliente` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(50) NOT NULL,
  `apellido` VARCHAR(50) NOT NULL,
  `correo` VARCHAR(100) NOT NULL UNIQUE,
  `telefono` VARCHAR(20) NULL,
  `contrasena` VARCHAR(255) NOT NULL,
  `fecha_registro` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_cliente`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `productos` (
  `id_producto` INT NOT NULL AUTO_INCREMENT,
  `codigo_producto` VARCHAR(20) NOT NULL UNIQUE,
  `nombre_producto` VARCHAR(100) NOT NULL,
  `id_categoria` INT NOT NULL,
  `precio` DECIMAL(10,2) NOT NULL,
  `stock` INT NOT NULL DEFAULT 0,
  `descripcion_producto` TEXT NULL,
  `detalles_producto` TEXT NULL,
  `id_color` INT NOT NULL,
  `id_material` INT NOT NULL,
  `alto_cm` DECIMAL(5,2) NULL,
  `ancho_cm` DECIMAL(5,2) NULL,
  `profundidad_cm` DECIMAL(5,2) NULL,
  `peso_kg` DECIMAL(5,2) NULL,
  `informacion_adicional` TEXT NULL,
  PRIMARY KEY (`id_producto`),
  CONSTRAINT `fk_productos_categorias` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_productos_colores` FOREIGN KEY (`id_color`) REFERENCES `colores` (`id_color`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_productos_materiales` FOREIGN KEY (`id_material`) REFERENCES `materiales` (`id_material`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `pedidos` (
  `id_pedido` INT NOT NULL AUTO_INCREMENT,
  `id_cliente` INT NOT NULL,
  `fecha_pedido` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `estado_pedido` VARCHAR(30) NOT NULL,
  `total` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`id_pedido`),
  CONSTRAINT `fk_pedidos_clientes` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `detalle_pedido` (
  `id_detalle` INT NOT NULL AUTO_INCREMENT,
  `id_pedido` INT NOT NULL,
  `id_producto` INT NOT NULL,
  `cantidad` INT NOT NULL,
  `precio_unitario` DECIMAL(10,2) NOT NULL,
  `subtotal` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  CONSTRAINT `fk_detalle_pedidos` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_detalle_productos` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `envios` (
  `id_envio` INT NOT NULL AUTO_INCREMENT,
  `id_pedido` INT NOT NULL,
  `estado_envio` VARCHAR(50) NOT NULL,
  `empresa_envio` VARCHAR(100) NULL,
  `numero_guia` VARCHAR(100) NULL,
  PRIMARY KEY (`id_envio`),
  CONSTRAINT `fk_envios_pedidos` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB;
