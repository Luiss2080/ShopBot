-- Migration: create_ordenes_table
-- Base: shopbot_db
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `ordenes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numeroOrden` varchar(255) NOT NULL,
  `sessionId` varchar(255) NOT NULL,
  `nombreCliente` varchar(255) NOT NULL,
  `telefonoCliente` varchar(255) NOT NULL,
  `direccionEnvio` varchar(255) NOT NULL,
  `total` float NOT NULL DEFAULT '0',
  `estado` varchar(255) NOT NULL DEFAULT 'COMPLETADO',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numeroOrden` (`numeroOrden`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SET FOREIGN_KEY_CHECKS=1;
