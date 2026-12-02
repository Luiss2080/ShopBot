-- Seeder: productos_seeder (8 registros)
-- Base: shopbot_db
SET FOREIGN_KEY_CHECKS=0;
SET NAMES utf8mb4;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `categoria`, `stock`, `imagen`, `createdAt`, `updatedAt`) VALUES (1,'MacBook Pro M3 Max 16\"','Portátil de altísimo rendimiento con chip M3 Max, 36GB RAM y 1TB SSD. Ideal para profesionales creativos y desarrolladores exigentes.',3499,'laptops',5,'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56'),(2,'Dell XPS 15','Elegancia y potencia en Windows. Pantalla OLED 4K, Intel Core i9, 32GB RAM y NVIDIA RTX 4070. Chasis de aluminio mecanizado.',2299.99,'laptops',12,'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56'),(3,'Teclado Keychron Q1 Pro','Teclado mecánico inalámbrico custom de formato 75%. Cuerpo de aluminio sólido, soporte QMK/VIA y conectividad Bluetooth.',199,'accesorios',25,'https://images.unsplash.com/photo-1595225476474-87563907a212?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56'),(4,'Logitech MX Master 3S','El ratón definitivo para la productividad. Clics silenciosos, sensor de 8K DPI para cualquier superficie y scroll MagSpeed.',99.99,'accesorios',40,'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56'),(5,'Monitor LG UltraWide 34\" Curved','Inmersión total para tu setup. Panel Nano IPS, 144Hz, resolución WQHD (3440 x 1440) y soporte HDR 400.',650,'monitores',8,'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56'),(6,'Auriculares Sony WH-1000XM5','Cancelación de ruido líder en la industria. Audio Hi-Res inalámbrico y batería de 30 horas. Comodidad extrema.',348,'audio',15,'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56'),(7,'Monitor Apple Studio Display','Monitor Retina 5K de 27 pulgadas. Cámara ultra gran angular de 12 MP con Encuadre Centrado y audio espacial.',1599,'monitores',3,'https://images.unsplash.com/photo-1551645120-d70bfe84c826?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56'),(8,'Micrófono Shure SM7B','El estándar de la industria para podcasting y streaming. Rechazo electromagnético avanzado y filtro anti-pop integrado.',399,'audio',10,'https://images.unsplash.com/photo-1598550476439-6847785fcea6?auto=format&fit=crop&q=80&w=800','2026-08-17 03:08:56','2026-08-17 03:08:56');
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

SET FOREIGN_KEY_CHECKS=1;
