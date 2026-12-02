-- Migration: create_historialchats_table
-- Base: shopbot_db
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `historialchats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sessionId` varchar(255) DEFAULT NULL,
  `mensajeUsuario` text NOT NULL,
  `respuestaBot` text NOT NULL,
  `intencionDetectada` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SET FOREIGN_KEY_CHECKS=1;
