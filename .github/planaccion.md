# Plan de Acción — ERP Gestión Comercial Empresarial
**Empresa demo**: Distribuidora Nexo S.A. de C.V.  
**Año fiscal**: 2026  
**Stack**: Flutter Web · Provider · GoRouter · PlutoGrid · fl_chart  
**Datos**: 100% hardcodeados en memoria (sin backend, sin auth, sin persistencia)

---

## FASE 0 — Limpieza de la base antigua
> Eliminar todo rastro del proyecto RRHH/CRM anterior antes de construir.

- [ ] Vaciar `lib/data/mock_data.dart` (eliminar modelos de HR/CRM)
- [ ] Limpiar `lib/providers/visual_state_provider.dart` (eliminar lista `isTaped` con módulos viejos, conservar solo lógica de tema y navegación)
- [ ] Limpiar `lib/providers/providers.dart` (eliminar barrel imports de providers viejos)
- [ ] Limpiar `lib/pages/pages.dart` (dejar solo el barrel file vacío listo para nuevas páginas)
- [ ] Limpiar `lib/models/models.dart` (eliminar modelos del sistema anterior)
- [ ] Limpiar `lib/router/router.dart` (dejar placeholder temporal en `/` mientras se construye)
- [ ] Verificar que `flutter run -d chrome` compila sin errores tras la limpieza

---

## FASE 1 — Cimientos del sistema
> Establecer la base técnica sobre la que se construirán todos los módulos.

### 1.1 · Theme Enterprise
- [ ] Reescribir `lib/theme/theme.dart` con la paleta completa definida en las instrucciones
- [ ] Colores modo claro: `primary`, `success`, `warning`, `error`, `info`, `indigo`, `neutral`, `background`, `surface`, `border`, texto
- [ ] Colores modo oscuro: equivalentes dark de toda la paleta
- [ ] Propiedades de tipografía con Google Fonts Inter
- [ ] Método `AppTheme.of(context)` que retorna el tema activo
- [ ] Verificar toggle claro/oscuro funcional

### 1.2 · Modelos de Datos
- [ ] Crear `Cliente` (razón social, RFC, segmento, crédito, etc.)
- [ ] Crear `Vendedor` (zona, meta, comisión)
- [ ] Crear `Producto` (SKU, costo, precio, stock)
- [ ] Crear `LineaDocumento` (compartida en cotizaciones y órdenes)
- [ ] Crear `Cotizacion` (con lista de líneas, totales, estatus)
- [ ] Crear `OrdenVenta` (referencia a cotización, estatus envío)
- [ ] Crear `Factura` (UUID CFDI simulado, saldo pendiente)
- [ ] Crear `Pago` (forma de pago, referencia)
- [ ] Crear `NotaCredito` (motivo, factura origen)
- [ ] Crear `Envio` (transportista, guía, estatus)
- [ ] Crear `EventoAuditoria` (módulo, acción, referencia)
- [ ] Crear `UsuarioSistema` (rol, permisos, último acceso)
- [ ] Exportar todo desde `lib/models/models.dart`

### 1.3 · Mock Data
- [ ] Generar 70 clientes empresariales con datos realistas (B2B)
- [ ] Generar 10 vendedores con zonas y metas distintas
- [ ] Generar 180 productos (SKUs de material eléctrico/industrial)
- [ ] Generar 120 cotizaciones con distintos estatus y vendedores
- [ ] Generar 85 órdenes de venta (algunas convertidas de cotizaciones)
- [ ] Generar 75 facturas con saldos y fechas de vencimiento variados
- [ ] Generar 50 pagos aplicados a facturas
- [ ] Generar 20 notas de crédito
- [ ] Generar 80 envíos vinculados a órdenes
- [ ] Generar 150 eventos de auditoría
- [ ] Generar 12 usuarios del sistema con distintos roles
- [ ] Generar series de datos mensuales para gráficas (ventas vs cobrado, 12 meses)

### 1.4 · Router
- [ ] Definir las 16 rutas en `lib/router/router.dart`
- [ ] Todas las páginas dentro de `ShellRoute` (MainContainer como shell)
- [ ] Sin animaciones de transición (`NoTransitionPage`)
- [ ] Sin autenticación (acceso directo)
- [ ] Ruta de error → `PageNotFoundPage`

### 1.5 · VisualStateProvider
- [ ] Refactorizar para gestionar la ruta/página activa del sidebar
- [ ] Mantener lógica de toggle tema claro/oscuro
- [ ] Estado del sidebar (expandido/colapsado en desktop)
- [ ] Estado del drawer en mobile

---

## FASE 2 — Layout Principal (Shell)
> El contenedor que envuelve todas las páginas: sidebar + header + área de contenido.

### 2.1 · MainContainer
- [ ] Crear `lib/pages/main_container/main_container_page.dart`
- [ ] Estructura: `Row(Sidebar, Expanded(Column(Header, PageContent)))`
- [ ] Responsive: sidebar fijo en desktop, drawer en mobile
- [ ] Fondo con color `background` del tema activo

### 2.2 · Sidebar (Desktop)
- [ ] Crear `lib/widgets/sidebar/sidebar_widget.dart`
- [ ] Logo + nombre de empresa en la parte superior
- [ ] 5 grupos de módulos con acento de color por grupo:
  - COMERCIAL (azul)
  - FINANCIERO (verde)
  - OPERATIVO (amber)
  - ANALÍTICO (índigo)
  - ADMINISTRATIVO (rojo)
- [ ] Cada grupo: encabezado con label + ícono de color + ítems de menú
- [ ] Ítem activo: fondo con opacidad baja del color primario
- [ ] Hover sutil en ítems
- [ ] Botón "Salir de la Demo" al fondo → abre `https://cbluna.com/`
- [ ] Ancho fijo: 240px

### 2.3 · Header (Desktop)
- [ ] Crear `lib/widgets/header/header_widget.dart`
- [ ] Título de la página actual (breadcrumb simple)
- [ ] Toggle de tema claro/oscuro
- [ ] Avatar + nombre de usuario simulado
- [ ] Fecha actual

### 2.4 · Navbar Mobile
- [ ] Crear `lib/widgets/navbar/navbar_widget.dart`
- [ ] Botón hamburguesa que abre el Drawer con el sidebar completo
- [ ] Misma estructura de grupos y módulos que el sidebar desktop

---

## FASE 3 — Módulo Comercial
> El núcleo del sistema: gestión de ventas y documentación comercial.

### 3.1 · Dashboard (`/`)
- [ ] Crear `lib/pages/dashboard/dashboard_page.dart`
- [ ] Crear `DashboardProvider` (o integrar en provider existente)
- [ ] 6 KPI cards: Ventas del mes, Cobrado, Por cobrar vencido, Cotizaciones activas, Órdenes en proceso, Margen bruto
- [ ] Gráfica de línea: Ventas vs Cobrado (12 meses)
- [ ] Gráfica de barras: Ventas por vendedor (mes actual, top 8)
- [ ] Gráfica donut: Distribución de facturas por estatus
- [ ] Gráfica de barras: Top 10 clientes por volumen
- [ ] Sección de alertas: facturas vencidas, cotizaciones por vencer

### 3.2 · Cotizaciones (`/cotizaciones`)
- [ ] Crear `lib/pages/cotizaciones/cotizaciones_page.dart`
- [ ] Crear `CotizacionProvider` con lista desde MockData
- [ ] PlutoGrid con columnas: Folio, Cliente, Vendedor, Fecha, Vigencia, Total, Estatus, Acciones
- [ ] Badges de estatus semánticos en la columna de estatus
- [ ] Filtros rápidos por estatus (chips/botones)
- [ ] Barra de búsqueda
- [ ] Botón "Nueva Cotización" (abre modal/panel con formulario simulado)
- [ ] Acciones por fila: Ver detalle, Convertir a OV, Duplicar, Cancelar
- [ ] Modal de detalle: líneas del documento, totales, datos del cliente

### 3.3 · Órdenes de Venta (`/ordenes-venta`)
- [ ] Crear `lib/pages/ordenes_venta/ordenes_venta_page.dart`
- [ ] Crear `OrdenVentaProvider`
- [ ] PlutoGrid con columnas: Folio OV, Folio COT, Cliente, Vendedor, Fecha, F.Entrega, Total, Estatus, Estatus Envío, Acciones
- [ ] Doble badge: estatus de la orden + estatus del envío
- [ ] Filtros por estatus
- [ ] Acciones: Ver detalle, Generar factura (simulado), Ver envío

### 3.4 · Clientes (`/clientes`)
- [ ] Crear `lib/pages/clientes/clientes_page.dart`
- [ ] Crear `ClienteProvider`
- [ ] PlutoGrid: Razón Social, RFC, Segmento, Ciudad, Vendedor, Límite crédito, Días crédito, Estatus, Acciones
- [ ] Filtros por segmento (A/B/C), estatus, ciudad
- [ ] Botón "Nuevo Cliente" con formulario simulado
- [ ] Acciones: Ver ficha, Editar, Historial de pedidos (modal con lista de OVs/facturas)

### 3.5 · Vendedores (`/vendedores`)
- [ ] Crear `lib/pages/vendedores/vendedores_page.dart`
- [ ] Crear `VendedorProvider`
- [ ] Vista de tarjetas: foto simulada (avatar), nombre, zona, meta, % cumplimiento, comisión
- [ ] Tabla inferior: datos detallados de todos los vendedores
- [ ] Gráfica de barras: ranking de vendedores por ventas del mes
- [ ] Indicador visual de cumplimiento de meta (progress bar)

---

## FASE 4 — Módulo Financiero
> Gestión de la cobranza, facturación y movimientos de dinero.

### 4.1 · Facturas (`/facturas`)
- [ ] Crear `lib/pages/facturas/facturas_page.dart`
- [ ] Crear `FacturaProvider`
- [ ] PlutoGrid: Folio FAC, UUID, Cliente, OV, Fecha, Vencimiento, Total, Saldo, Estatus, Acciones
- [ ] Estatus con color semántico: emitida(azul), parcial(amber), pagada(verde), vencida(rojo), cancelada(gris)
- [ ] Filtros por estatus
- [ ] Sección resumen: total facturado, total cobrado, saldo pendiente

### 4.2 · Cuentas por Cobrar (`/cuentas-por-cobrar`)
- [ ] Crear `lib/pages/cuentas_por_cobrar/cuentas_por_cobrar_page.dart`
- [ ] Crear `CobroProvider`
- [ ] 5 KPI cards de antigüedad: Total, <30 días, 30-60 días, 60-90 días, >90 días
- [ ] Tabla por cliente: saldo total, vencido, próximo a vencer, semáforo de riesgo
- [ ] Semáforo: verde (al corriente), amber (por vencer), rojo (vencido)

### 4.3 · Pagos Aplicados (`/pagos`)
- [ ] Crear `lib/pages/pagos/pagos_page.dart`
- [ ] Crear `PagoProvider`
- [ ] Tabla: Folio PAG, Cliente, Factura aplicada, Fecha, Monto, Forma de pago, Referencia
- [ ] Filtro por forma de pago y rango de fechas
- [ ] Total cobrado del período visible

### 4.4 · Notas de Crédito (`/notas-credito`)
- [ ] Crear `lib/pages/notas_credito/notas_credito_page.dart`
- [ ] Tabla: Folio NC, Factura origen, Cliente, Fecha, Monto, Motivo, Estatus
- [ ] Badges de estatus: vigente, aplicada, cancelada

---

## FASE 5 — Módulo Operativo
> Control logístico y de disponibilidad de productos.

### 5.1 · Inventario (`/inventario`)
- [ ] Crear `lib/pages/inventario/inventario_page.dart`
- [ ] Crear `InventarioProvider`
- [ ] Tabla PlutoGrid: SKU, Descripción, Categoría, Unidad, Stock disponible, Reservado, Disponible real, Precio lista, Costo, Margen%, Estatus
- [ ] Margen% con color: verde (>30%), amber (15-30%), rojo (<15%)
- [ ] Estatus del producto: activo, descontinuado, agotado
- [ ] Filtros por categoría y estatus
- [ ] KPIs: total de SKUs, valor del inventario, productos en bajo stock

### 5.2 · Envíos / Logística (`/envios`)
- [ ] Crear `lib/pages/envios/envios_page.dart`
- [ ] Tabla: Folio ENV, Folio OV, Cliente, Transportista, Guía, Fecha envío, Fecha entrega, Estatus
- [ ] Badges de estatus: preparando(amber), en_ruta(azul), entregado(verde), incidencia(rojo)
- [ ] Filtros por transportista y estatus

---

## FASE 6 — Módulo Analítico
> Vistas estratégicas para la toma de decisiones.

### 6.1 · Reportes (`/reportes`)
- [ ] Crear `lib/pages/reportes/reportes_page.dart`
- [ ] Selector de período (mes/trimestre/año)
- [ ] Gráfica de área: ventas mensuales del año
- [ ] Gráfica de barras: ventas por vendedor (período seleccionado)
- [ ] Gráfica de barras horizontales: ventas por categoría de producto
- [ ] Tabla: reporte de cobranza (facturado vs cobrado por mes)
- [ ] Botones "Exportar PDF" y "Exportar Excel" (solo muestran SnackBar de confirmación)

### 6.2 · Márgenes (`/margenes`)
- [ ] Crear `lib/pages/margenes/margenes_page.dart`
- [ ] Tabla: producto, precio lista, costo, margen $, margen % — ordenable
- [ ] Gráfica de barras: top 15 productos por margen bruto
- [ ] Tabla agrupada: margen promedio por categoría
- [ ] Gráfica de línea: evolución del margen promedio mensual

---

## FASE 7 — Módulo Administrativo
> Control de usuarios, configuración del sistema y trazabilidad.

### 7.1 · Configuración (`/configuracion`)
- [ ] Crear `lib/pages/configuracion/configuracion_page.dart`
- [ ] Sección datos de empresa (nombre, RFC, dirección, logo)
- [ ] Sección condiciones de pago (30, 60, 90 días — editable en demo)
- [ ] Sección categorías de productos (listado editable)
- [ ] Sección zonas de vendedores (listado editable)
- [ ] Sección parámetros fiscales (IVA 16%, foliado de documentos)
- [ ] Botón "Guardar" (SnackBar de confirmación)

### 7.2 · Usuarios y Roles (`/usuarios`)
- [ ] Crear `lib/pages/usuarios/usuarios_page.dart`
- [ ] Tabla: Nombre, Email, Rol, Último acceso, Estatus, Acciones
- [ ] Chips de roles con color por tipo: admin(rojo), gerente(índigo), vendedor(azul), finanzas(verde), operaciones(amber)
- [ ] Botón "Nuevo Usuario" con formulario simulado
- [ ] Acciones: Editar, Bloquear/Activar

### 7.3 · Auditoría (`/auditoria`)
- [ ] Crear `lib/pages/auditoria/auditoria_page.dart`
- [ ] Tabla: Timestamp, Usuario, Módulo, Acción, Descripción, Referencia
- [ ] Color por tipo de acción: crear(verde), editar(azul), eliminar(rojo), aprobar(índigo), cancelar(amber)
- [ ] Filtros: por fecha, usuario, módulo, tipo de acción
- [ ] 150 eventos pre-generados en MockData con datos realistas

---

## FASE 8 — Polish y Revisión Final
> Asegurar calidad visual y consistencia antes de presentar la demo.

- [ ] Revisión de responsividad: todas las páginas en mobile (≤768px)
- [ ] Verificar consistencia de colores en modo claro y modo oscuro en todos los módulos
- [ ] Revisar que todos los PlutoGrid tengan bordes redondeados y sombra estándar
- [ ] Confirmar que todos los badges de estatus usen los colores semánticos correctos
- [ ] Verificar navegación completa: todas las rutas del sidebar funcionan
- [ ] Verificar botón "Salir de la Demo" abre `https://cbluna.com/`
- [ ] Animaciones sutiles con `flutter_animate` en KPI cards y carga de datos
- [ ] Revisar formato de datos: moneda MXN, fechas en español, porcentajes
- [ ] Prueba de toggle tema claro ↔ oscuro en todas las páginas
- [ ] Verificar título de la app y favicon en el navegador

---

## Resumen de Páginas

| # | Ruta | Fase |
|---|------|------|
| 1 | `/` Dashboard | 3.1 |
| 2 | `/cotizaciones` | 3.2 |
| 3 | `/ordenes-venta` | 3.3 |
| 4 | `/clientes` | 3.4 |
| 5 | `/vendedores` | 3.5 |
| 6 | `/facturas` | 4.1 |
| 7 | `/cuentas-por-cobrar` | 4.2 |
| 8 | `/pagos` | 4.3 |
| 9 | `/notas-credito` | 4.4 |
| 10 | `/inventario` | 5.1 |
| 11 | `/envios` | 5.2 |
| 12 | `/reportes` | 6.1 |
| 13 | `/margenes` | 6.2 |
| 14 | `/configuracion` | 7.1 |
| 15 | `/usuarios` | 7.2 |
| 16 | `/auditoria` | 7.3 |
