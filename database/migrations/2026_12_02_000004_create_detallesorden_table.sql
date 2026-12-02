-- Migration: create_detallesorden_table
-- Base: shopbot_db
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `detallesorden` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ordenId` int NOT NULL,
  `productoId` int NOT NULL,
  `nombreProducto` varchar(255) NOT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  `precioUnitario` float NOT NULL,
  `subtotal` float NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ordenId` (`ordenId`),
  CONSTRAINT `detallesorden_ibfk_1` FOREIGN KEY (`ordenId`) REFERENCES `ordenes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SET FOREIGN_KEY_CHECKS=1;
