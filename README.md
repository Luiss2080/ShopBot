<div align="center">
  <img src="docs/assets/logo.svg" width="96" alt="Logo de ShopBot" />
  <h1>ShopBot V3 Ultra</h1>
  <p><b>Plataforma E-Commerce con Asistente Virtual Conversacional (Node-NLP), Arquitectura Modular por Dominios y Cobertura Automatizada de Pruebas.</b></p>
  <img src="https://img.shields.io/badge/arquitectura-modular%20por%20dominios-blue?style=for-the-badge" alt="Arquitectura por Dominios" />
  <img src="https://img.shields.io/badge/react-19-149eca?style=for-the-badge&logo=react&logoColor=white" alt="React 19" />
  <img src="https://img.shields.io/badge/express-5-000000?style=for-the-badge&logo=express&logoColor=white" alt="Express 5" />
  <img src="https://img.shields.io/badge/tailwind-3.4-06b6d4?style=for-the-badge&logo=tailwindcss&logoColor=white" alt="Tailwind 3.4" />
  <img src="https://img.shields.io/badge/tests-61%20pasan-16a34a?style=for-the-badge" alt="61 tests pasan" />
  <img src="https://img.shields.io/badge/cobertura-83%25-16a34a?style=for-the-badge" alt="Cobertura 83%" />
  <img src="https://img.shields.io/badge/swagger-activo-85ea2d?style=for-the-badge&logo=swagger&logoColor=black" alt="Swagger Activo" />
  <img src="https://img.shields.io/badge/licencia-MIT-lightgrey?style=for-the-badge" alt="Licencia MIT" />
  <p>
    <a href="#-inicio-rápido">Inicio rápido</a> ·
    <a href="#-características">Características</a> ·
    <a href="#️-arquitectura">Arquitectura</a> ·
    <a href="#-pruebas">Pruebas</a> ·
    <a href="#-lo-que-todavía-no-existe">Limitaciones</a> ·
    <a href="#-contribuir">Contribuir</a>
  </p>
</div>

---

## 🎬 Vista rápida

| Inicio | Catálogo |
|---|---|
| ![Página de inicio de ShopBot con el héroe azul y el botón del chat](docs/screenshots/inicio.png) | ![Catálogo de ShopBot con filtros por categoría y tarjetas de producto](docs/screenshots/catalogo.png) |

### 📱 Más capturas

App real con API y base de datos MySQL/MariaDB en local, con el catálogo del seed. Las fotos remotas de los productos se sustituyeron por iconos ilustrativos. Pulsa una imagen para verla en grande.

<table>
  <tr>
    <td align="center" valign="top" width="100%"><a href="docs/screenshots/chat-asistente.png"><img src="docs/screenshots/chat-asistente.png" width="100%" alt="Chat de ShopBot con tres productos sugeridos y botones Add" /></a><br /><sub>Asistente con micro-tarjetas de productos</sub></td>
  </tr>
</table>

<table>
  <tr>
    <td align="center" valign="top" width="50%"><a href="docs/screenshots/carrito.png"><img src="docs/screenshots/carrito.png" width="100%" alt="Panel lateral del carrito con dos productos y total" /></a><br /><sub>Carrito lateral con el total</sub></td>
    <td align="center" valign="top" width="50%"><a href="docs/screenshots/detalle-producto.png"><img src="docs/screenshots/detalle-producto.png" width="100%" alt="Ficha de un portátil con precio, stock y cantidad" /></a><br /><sub>Detalle de producto</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top" width="50%"><a href="docs/screenshots/ofertas.png"><img src="docs/screenshots/ofertas.png" width="100%" alt="Página de ofertas con banner naranja" /></a><br /><sub>Ofertas</sub></td>
    <td align="center" valign="top" width="50%"><a href="docs/screenshots/checkout-envio.png"><img src="docs/screenshots/checkout-envio.png" width="100%" alt="Checkout en el paso Envío con datos ficticios" /></a><br /><sub>Checkout, paso 1 de 3: envío</sub></td>
  </tr>
</table>

<table>
  <tr>
    <td align="center" valign="top" width="74%"><a href="docs/screenshots/swagger.png"><img src="docs/screenshots/swagger.png" width="100%" alt="Documentación Swagger con los grupos de la API" /></a><br /><sub>Documentación Swagger en <code>/api-docs</code></sub></td>
    <td align="center" valign="top" width="26%"><a href="docs/screenshots/movil.png"><img src="docs/screenshots/movil.png" width="100%" alt="Catálogo en pantalla de móvil" /></a><br /><sub>Catálogo en el móvil</sub></td>
  </tr>
</table>

## ✨ Características

| Característica | Detalle Técnico |
|---|---|
| **Catálogo de Productos** | Listado de productos con filtros por categoría, vista rápida modal y búsqueda parametrizada vía `ClienteApiProductos`. |
| **Carrito Persistente** | Gestión reactiva de carrito ligada a sesión vía cabecera `x-session-id`, cálculo dinámico de subtotales y cantidades. |
| **Autenticación y Cuentas** | Registro y login seguro con sal y hashing criptográfico `scrypt`, contexto reactivo global (`useEstadoSesion`) y persistencia. |
| **Órdenes y Checkout ACID** | Creación de pedidos persistentes (`Ordenes` y `DetallesOrden`), numeración única (`ORD-...`) y vaciado atómico de cesta en una sola transacción. |
| **Asistente Inteligente (NLP)** | Motor `Node-NLP` integrado con clasificación semántica de intenciones (`saludo`, `consulta_producto`, `agregar_carrito`, fallback). |
| **Respuestas Enriquecidas** | El bot retorna texto contextual, opciones rápidas de navegación (chips interactivos) y micro-tarjetas de productos con compra directa. |
| **Documentación Interactiva** | Documentación OpenAPI / Swagger integrada y operativa en `/api-docs`. |
| **Monitoreo y Salud** | Endpoint `/api/salud` para healthchecks en entornos de producción y CI/CD. |

## 🏗️ Arquitectura

El sistema aplica los principios de **Clean Code**, **SOLID (especialmente DIP)**, **Separation of Concerns** y una estricta **restricción de tamaño de archivos (< 200 líneas)**:

```mermaid
flowchart TD
    subgraph Cliente["Frontend: React 19 + Vite (cliente/src/)"]
        subgraph ModulosCliente["Módulos por Dominio"]
            CatUI["Catálogo: Tarjeta, Grilla, Modal"]
            CarUI["Carrito: PanelLateral, Resumen"]
            ChatUI["Chatbot: Ventana, Burbuja, Carrusel"]
        end
        subgraph ServiciosCliente["Servicios de Dominio"]
            ClientProd["ClienteApiProductos"]
            ClientCart["ClienteApiCarrito"]
            ClientChat["ClienteApiChatbot"]
        end
        AxiosShared["InstanciaClienteHttpAxios (x-session-id)"]
    end

    subgraph Servidor["Backend: Express 5 + Sequelize (servidor/)"]
        subgraph DominiosBackend["Dominios Funcionales"]
            subgraph DomProd["Dominio: Productos"]
                RutasProd["DefinicionRutasProductos"] --> CtrlProd["ControladorEndpointsProductos"]
                CtrlProd --> ServProd["ServicioGestionProductos"]
                ServProd --> RepoProd["RepositorioProductosSequelize"]
            end
            subgraph DomCart["Dominio: Carrito"]
                RutasCart["DefinicionRutasCarrito"] --> CtrlCart["ControladorEndpointsCarrito"]
                CtrlCart --> ServCart["ServicioGestionCarrito"]
                ServCart --> RepoCart["RepositorioCarritoSequelize"]
            end
            subgraph DomChat["Dominio: Asistente Chat"]
                RutasChat["DefinicionRutasChat"] --> CtrlChat["ControladorEndpointsChat"]
                CtrlChat --> ServChat["OrquestadorProcesamientoMensajes"]
                ServChat --> MotorNLP["ClasificadorIntencionesNlp"]
                ServChat --> GenResp["GeneradorRespuestasContextuales"]
            end
        end
        MW["Middlewares: Manejo de Errores, Logger, Sesión"]
    end

    DB[("Base de Datos MySQL (Sequelize ORM)")]

    ModulosCliente --> ServiciosCliente --> AxiosShared
    AxiosShared -->|Peticiones HTTP REST| MW
    MW --> DomProd & DomCart & DomChat
    RepoProd & RepoCart --> DB
```

### 📁 Estructura del Código Fuente

```text
ShopBot/
├── cliente/src/
│   ├── modulos/
│   │   ├── catalogo/        # TarjetaProductoCatalogo, GrillaProductos, ClienteApiProductos
│   │   ├── carrito/         # PanelLateralCarrito, ClienteApiCarrito
│   │   ├── autenticacion/   # ModalAutenticacionCliente, FormularioCredenciales
│   │   └── asistente-conversacional/ # VentanaFlotanteChat, useConversacionChatbot, etc.
│   ├── compartido/          # InstanciaClienteHttpAxios, GestorIdentificadorSesion
│   └── pages/               # Vistas SPA (Home, Catalog, Checkout, Offers, About)
│
├── servidor/
│   ├── dominios/
│   │   ├── productos/       # Modelos, Repositorios, Servicios, Validadores, Controladores, Rutas
│   │   ├── carrito/         # Modelos, Repositorios, Servicios, Validadores, Controladores, Rutas
│   │   └── asistente-chat/  # Motor NLP, Generadores, Repositorios, Controladores, Rutas
│   ├── configuracion/       # Variables de entorno, Sequelize pool, Swagger
│   ├── constantes/          # Códigos HTTP y diálogos del sistema
│   ├── middlewares/         # Manejo centralizado de errores y logs
│   └── InicializadorServidorHttp.js
│
├── tests/
│   ├── unitarios/           # Productos, Carrito y Clasificador NLP (aislados con mocks)
│   └── integracion/         # Productos, Carrito, Chat, Salud y Swagger
│
├── index.js                 # Punto de entrada y arranque del servidor
└── README.md
```

## 🚀 Inicio rápido

### 1. Requisitos
- **Node.js**: v18 o superior (validado en v24).
- **MySQL**: 8.x en `127.0.0.1:3306`, base de datos `shopbot_db`.

### 2. Instalación y Puesta en Marcha
```bash
# 1. Instalar dependencias raíz y cliente
npm install
cd cliente && npm install && cd ..

# 2. Migrar y sembrar la base de datos MySQL
npx sequelize-cli db:migrate
npx sequelize-cli db:seed:all

# 3. Iniciar entorno completo (API Express en :3000 + Cliente Vite en :5173)
npm run dev:all
```

## 📚 Documentación API (Swagger)

Una vez iniciado el servidor, accede a la documentación interactiva en:
👉 **[http://localhost:3000/api-docs](http://localhost:3000/api-docs)**

## 🧪 Pruebas

El proyecto cuenta con una suite completa de 61 pruebas unitarias y de integración que se ejecutan sin colgar el event loop, con un 83.01% de cobertura de código (superando con holgura el 70% requerido):

```bash
# Ejecutar todas las suites de prueba (15 suites, 61 pruebas)
npm test

# Ejecutar con análisis y reporte de cobertura formal
npm run test:coverage
```

### Resultados de la Suite (100% de Éxito en 15 Suites / 61 Tests):
- `tests/unitarios/ServicioGestionProductos.test.js`: Pruebas de reglas de catálogo con repositorios simulados.
- `tests/unitarios/ServicioGestionCarrito.test.js`: Validación de cálculo de subtotales, totales y control de stock.
- `tests/unitarios/ServicioGestionOrdenes.test.js`: Pruebas de transacción atómica y vaciado de carrito.
- `tests/unitarios/ClasificadorIntencionesNlp.test.js`: Validación de precisión, resiliencia y fallback del motor NLP.
- `tests/integracion/RutasApiProductos.test.js`: Pruebas de transporte HTTP para catálogo y filtros.
- `tests/integracion/RutasApiCarrito.test.js`: Pruebas de sesión persistente y manipulación de cesta.
- `tests/integracion/RutasApiOrdenes.test.js`: Pruebas de creación de órdenes y vaciado de cesta.
- `tests/integracion/RutasApiSaludYDocumentacion.test.js`: Healthcheck `/api/salud` y documentación Swagger `/api-docs`.
- `tests/integracion/RutasApiHistorialChatPersistente.test.js`: Persistencia de interacciones conversacionales en MySQL.
- `tests/rutas-chat.test.js`: Flujo conversacional end-to-end con el bot.

## 🔒 Seguridad

- El origen permitido por CORS se define con `CORS_ORIGIN`. Si no se indica, la API acepta **cualquier origen** (`*`): ponlo antes de publicar.
- Las contraseñas se guardan con sal y `scrypt`.
- El carrito y los pedidos se identifican con la cabecera `x-session-id`: quien conozca ese identificador puede consultarlos. No lo compartas ni lo escribas en registros.
- `.env` no se versiona; usa `.env.ejemplo` como guía.

## 🚧 Lo que todavía no existe

Comprobado al ejecutar la app completa con base de datos:

- **Hay intenciones mal clasificadas:** «ver catalogo» y «quiero ver laptops» se interpretaron como una despedida. «hola» y «agregar al carrito» sí responden bien.
- **El modo oscuro está incompleto:** cambian la cabecera y los filtros, pero el fondo y las tarjetas siguen claros.

## 🤝 Contribuir

¡Las contribuciones son bienvenidas! Para errores o ideas, abre un [issue](../../issues/new). Para cambios de código, haz un fork, crea una rama y envía un pull request explicando qué cambia y cómo lo probaste.

## 📄 Licencia

Este proyecto está bajo la Licencia **MIT** (consulta el archivo [LICENSE](LICENSE)).
