// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
// ============================================================================
// MOCK DATA — ERP Gestión Comercial Empresarial
// Empresa: Distribuidora Nexo S.A. de C.V.
// Año fiscal: 2026 | Todos los datos son simulados y viven en memoria
// ============================================================================
library;

import 'package:nethive_neo/models/models.dart';

class MockData {
  MockData._();

  // ─── Vendedores ─────────────────────────────────────────────────────────────
  static final List<Vendedor> vendedores = [
    Vendedor(id: 'V01', nombre: 'Carlos Mendoza Ríos', email: 'c.mendoza@nexo.mx', telefono: '811-234-5678', zona: 'Norte', estatus: 'activo', comisionPct: 3.5, metaMensual: 800000, fechaIngreso: DateTime(2019, 3, 1)),
    Vendedor(id: 'V02', nombre: 'Ana López Sánchez', email: 'a.lopez@nexo.mx', telefono: '744-345-6789', zona: 'Sur', estatus: 'activo', comisionPct: 3.0, metaMensual: 650000, fechaIngreso: DateTime(2020, 6, 15)),
    Vendedor(id: 'V03', nombre: 'Roberto Pérez Gómez', email: 'r.perez@nexo.mx', telefono: '222-456-7890', zona: 'Centro', estatus: 'activo', comisionPct: 4.0, metaMensual: 950000, fechaIngreso: DateTime(2018, 1, 10)),
    Vendedor(id: 'V04', nombre: 'María García Torres', email: 'm.garcia@nexo.mx', telefono: '477-567-8901', zona: 'Bajío', estatus: 'activo', comisionPct: 3.5, metaMensual: 720000, fechaIngreso: DateTime(2021, 2, 28)),
    Vendedor(id: 'V05', nombre: 'Juan Torres Villanueva', email: 'j.torres@nexo.mx', telefono: '614-678-9012', zona: 'Noreste', estatus: 'activo', comisionPct: 3.0, metaMensual: 600000, fechaIngreso: DateTime(2022, 5, 1)),
    Vendedor(id: 'V06', nombre: 'Patricia Vega Morales', email: 'p.vega@nexo.mx', telefono: '333-789-0123', zona: 'Occidente', estatus: 'activo', comisionPct: 3.5, metaMensual: 750000, fechaIngreso: DateTime(2019, 9, 20)),
    Vendedor(id: 'V07', nombre: 'Luis Hernández Cruz', email: 'l.hernandez@nexo.mx', telefono: '999-890-1234', zona: 'Sureste', estatus: 'activo', comisionPct: 3.0, metaMensual: 580000, fechaIngreso: DateTime(2020, 11, 5)),
    Vendedor(id: 'V08', nombre: 'Gloria Martínez Rueda', email: 'g.martinez@nexo.mx', telefono: '55-9012-3456', zona: 'CDMX Norte', estatus: 'activo', comisionPct: 4.0, metaMensual: 1000000, fechaIngreso: DateTime(2017, 7, 15)),
    Vendedor(id: 'V09', nombre: 'Andrés Ruiz Peña', email: 'a.ruiz@nexo.mx', telefono: '55-0123-4567', zona: 'CDMX Sur', estatus: 'activo', comisionPct: 3.5, metaMensual: 850000, fechaIngreso: DateTime(2021, 8, 1)),
    Vendedor(id: 'V10', nombre: 'Claudia Flores Nava', email: 'c.flores@nexo.mx', telefono: '229-012-3456', zona: 'Golfo', estatus: 'inactivo', comisionPct: 3.0, metaMensual: 620000, fechaIngreso: DateTime(2022, 3, 10)),
  ];

  // ─── Clientes ────────────────────────────────────────────────────────────────
  static final List<Cliente> clientes = [
    Cliente(id: 'CLI01', razonSocial: 'Constructora Integral del Norte S.A.', rfc: 'CIN900215AB8', contactoPrincipal: 'Ing. Rafael Domínguez', email: 'compras@constructoranorte.mx', telefono: '811-100-2030', ciudad: 'Monterrey', estado: 'Nuevo León', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2020, 4, 10), limiteCredito: 500000, diasCredito: 60, vendedorId: 'V01'),
    Cliente(id: 'CLI02', razonSocial: 'Grupo Industrial Laguna S.A. de C.V.', rfc: 'GIL850320CD3', contactoPrincipal: 'Lic. Norma Carrillo', email: 'norma.carrillo@grupoindustrial.mx', telefono: '871-200-3040', ciudad: 'Torreón', estado: 'Coahuila', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2019, 8, 20), limiteCredito: 400000, diasCredito: 60, vendedorId: 'V01'),
    Cliente(id: 'CLI03', razonSocial: 'Instalaciones Técnicas del Bajío S.C.', rfc: 'ITB920610EF5', contactoPrincipal: 'Ing. Gerardo Olvera', email: 'gerardo@instbajio.mx', telefono: '477-300-4050', ciudad: 'León', estado: 'Guanajuato', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2021, 1, 15), limiteCredito: 250000, diasCredito: 30, vendedorId: 'V04'),
    Cliente(id: 'CLI04', razonSocial: 'Planta Automotriz Guanajuato S.A. de C.V.', rfc: 'PAG780510GH7', contactoPrincipal: 'Arq. Sofía Medina', email: 'adquisiciones@pagauto.mx', telefono: '461-400-5060', ciudad: 'Celaya', estado: 'Guanajuato', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2018, 5, 8), limiteCredito: 600000, diasCredito: 90, vendedorId: 'V04'),
    Cliente(id: 'CLI05', razonSocial: 'Inmobiliaria Cumbres Guadalajara S.A.', rfc: 'ICG930722IJ9', contactoPrincipal: 'C.P. Beatriz Salazar', email: 'bsalazar@cumbresgjl.mx', telefono: '333-500-6070', ciudad: 'Guadalajara', estado: 'Jalisco', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2020, 11, 3), limiteCredito: 300000, diasCredito: 60, vendedorId: 'V06'),
    Cliente(id: 'CLI06', razonSocial: 'Zona Comercial Tlaquepaque S.A. de C.V.', rfc: 'ZCT001105KL1', contactoPrincipal: 'Sr. Marco Pizaño', email: 'marco.pizano@zctlaq.mx', telefono: '333-600-7080', ciudad: 'Tlaquepaque', estado: 'Jalisco', segmento: 'C', estatus: 'activo', fechaAlta: DateTime(2022, 6, 17), limiteCredito: 150000, diasCredito: 30, vendedorId: 'V06'),
    Cliente(id: 'CLI07', razonSocial: 'Constructora Herradura Puebla S.A.', rfc: 'CHP881215MN3', contactoPrincipal: 'Ing. Héctor Bravo', email: 'hbravo@herradura.mx', telefono: '222-700-8090', ciudad: 'Puebla', estado: 'Puebla', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2021, 3, 22), limiteCredito: 280000, diasCredito: 60, vendedorId: 'V03'),
    Cliente(id: 'CLI08', razonSocial: 'Hospital Regional del Sur S.S.A.', rfc: 'HRS750318OP5', contactoPrincipal: 'Mtro. Isaac Fuentes', email: 'compras@hospitalregionalsur.gob.mx', telefono: '951-800-9000', ciudad: 'Oaxaca', estado: 'Oaxaca', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2019, 12, 5), limiteCredito: 220000, diasCredito: 90, vendedorId: 'V07'),
    Cliente(id: 'CLI09', razonSocial: 'Supermercados del Sureste S.A. de C.V.', rfc: 'SSS920420QR7', contactoPrincipal: 'Lic. Carmen Espinosa', email: 'cespinosa@supersureste.mx', telefono: '999-900-1010', ciudad: 'Mérida', estado: 'Yucatán', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2020, 7, 14), limiteCredito: 450000, diasCredito: 60, vendedorId: 'V07'),
    Cliente(id: 'CLI10', razonSocial: 'Marina Acapulco Residencial S.A.', rfc: 'MAR010330ST9', contactoPrincipal: 'Arq. Diego Hidalgo', email: 'dhidalgo@marinaacapulco.mx', telefono: '744-010-1112', ciudad: 'Acapulco', estado: 'Guerrero', segmento: 'C', estatus: 'activo', fechaAlta: DateTime(2022, 9, 1), limiteCredito: 180000, diasCredito: 30, vendedorId: 'V02'),
    Cliente(id: 'CLI11', razonSocial: 'Cervecería del Golfo S.A. de C.V.', rfc: 'CGO830612UV1', contactoPrincipal: 'Ing. Tomás Reyes', email: 'treyes@cervegolfo.mx', telefono: '833-111-2223', ciudad: 'Tampico', estado: 'Tamaulipas', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2019, 2, 18), limiteCredito: 500000, diasCredito: 60, vendedorId: 'V10'),
    Cliente(id: 'CLI12', razonSocial: 'Petroquímica Tabasco Norte S.A. de C.V.', rfc: 'PTN760825WX3', contactoPrincipal: 'Dr. Ernesto Lastra', email: 'elastra@petroquimica.mx', telefono: '993-222-3334', ciudad: 'Villahermosa', estado: 'Tabasco', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2017, 10, 30), limiteCredito: 700000, diasCredito: 90, vendedorId: 'V07'),
    Cliente(id: 'CLI13', razonSocial: 'Hoteles Palacio del Sol S.A. de C.V.', rfc: 'HPS940915YZ5', contactoPrincipal: 'Lic. Verónica Aguirre', email: 'vaguirre@palaciosol.mx', telefono: '55-3333-4445', ciudad: 'Ciudad de México', estado: 'CDMX', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2020, 3, 25), limiteCredito: 600000, diasCredito: 60, vendedorId: 'V08'),
    Cliente(id: 'CLI14', razonSocial: 'CFE Suministro Básico Norte S.A.', rfc: 'CSB901010AA1', contactoPrincipal: 'Ing. Roberto Suárez', email: 'rsuarez@cfenorte.gob.mx', telefono: '811-444-5556', ciudad: 'Monterrey', estado: 'Nuevo León', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2016, 6, 1), limiteCredito: 1000000, diasCredito: 90, vendedorId: 'V01'),
    Cliente(id: 'CLI15', razonSocial: 'Gobierno del Estado de Jalisco', rfc: 'GEJ000101AB2', contactoPrincipal: 'Lic. Arturo Campos', email: 'acampos@jalisco.gob.mx', telefono: '333-555-6667', ciudad: 'Guadalajara', estado: 'Jalisco', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2018, 9, 15), limiteCredito: 800000, diasCredito: 90, vendedorId: 'V06'),
    Cliente(id: 'CLI16', razonSocial: 'Universidad Tecnológica de Coahuila A.C.', rfc: 'UTC921220BC3', contactoPrincipal: 'Mtro. Felipe Castillo', email: 'fcastillo@utcoahuila.edu.mx', telefono: '844-666-7778', ciudad: 'Saltillo', estado: 'Coahuila', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2021, 10, 8), limiteCredito: 250000, diasCredito: 30, vendedorId: 'V01'),
    Cliente(id: 'CLI17', razonSocial: 'Distribuidora Regional de Maquinaria S.A.', rfc: 'DRM880714CD4', contactoPrincipal: 'Ing. Sandra Venegas', email: 'svenegas@distrmaq.mx', telefono: '442-777-8889', ciudad: 'Querétaro', estado: 'Querétaro', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2020, 5, 20), limiteCredito: 300000, diasCredito: 60, vendedorId: 'V03'),
    Cliente(id: 'CLI18', razonSocial: 'Parque Industrial Silao S.A. de C.V.', rfc: 'PIS960305DE5', contactoPrincipal: 'Ing. Óscar Navarrete', email: 'onavarrete@pgsilao.mx', telefono: '472-888-9990', ciudad: 'Silao', estado: 'Guanajuato', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2019, 7, 12), limiteCredito: 550000, diasCredito: 60, vendedorId: 'V04'),
    Cliente(id: 'CLI19', razonSocial: 'Tiendas del Norte S.A. de C.V.', rfc: 'TDN030828EF6', contactoPrincipal: 'Lic. Raúl Padilla', email: 'rpadilla@tiendasnorte.mx', telefono: '614-999-0001', ciudad: 'Chihuahua', estado: 'Chihuahua', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2022, 1, 6), limiteCredito: 350000, diasCredito: 60, vendedorId: 'V05'),
    Cliente(id: 'CLI20', razonSocial: 'Grupo Desarrollador Inmobiliario S.A.', rfc: 'GDI871120FG7', contactoPrincipal: 'Arq. Liliana Osorio', email: 'losorio@gdibaja.mx', telefono: '664-000-1112', ciudad: 'Tijuana', estado: 'Baja California', segmento: 'A', estatus: 'activo', fechaAlta: DateTime(2019, 4, 18), limiteCredito: 480000, diasCredito: 60, vendedorId: 'V05'),
    Cliente(id: 'CLI21', razonSocial: 'Clínica Santa Fé S.C.', rfc: 'CSF991005GH8', contactoPrincipal: 'Dr. Javier Quintana', email: 'jquintana@clinicasantafe.mx', telefono: '55-4444-5556', ciudad: 'Ciudad de México', estado: 'CDMX', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2022, 8, 30), limiteCredito: 200000, diasCredito: 30, vendedorId: 'V08'),
    Cliente(id: 'CLI22', razonSocial: 'Servicio de Mantenimiento Industrial S.C.', rfc: 'SMI101215IJ9', contactoPrincipal: 'Ing. Marco Lara', email: 'mlara@smindust.mx', telefono: '55-5555-6667', ciudad: 'Ciudad de México', estado: 'CDMX', segmento: 'C', estatus: 'inactivo', fechaAlta: DateTime(2023, 3, 14), limiteCredito: 120000, diasCredito: 30, vendedorId: 'V09'),
    Cliente(id: 'CLI23', razonSocial: 'Tecnología Aplicada del Sureste S.A.', rfc: 'TAS980425JK1', contactoPrincipal: 'Lic. Pamela Uc', email: 'puc@tecnaaplicada.mx', telefono: '998-666-7778', ciudad: 'Cancún', estado: 'Quintana Roo', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2021, 11, 22), limiteCredito: 280000, diasCredito: 60, vendedorId: 'V07'),
    Cliente(id: 'CLI24', razonSocial: 'Empresas del Centro S.A. de C.V.', rfc: 'ECE900608KL2', contactoPrincipal: 'C.P. Rodrigo Sandoval', email: 'rsandoval@emprcentro.mx', telefono: '722-777-8889', ciudad: 'Toluca', estado: 'Estado de México', segmento: 'B', estatus: 'activo', fechaAlta: DateTime(2020, 9, 10), limiteCredito: 330000, diasCredito: 60, vendedorId: 'V09'),
    Cliente(id: 'CLI25', razonSocial: 'Infraestructura Portuaria del Golfo S.A.', rfc: 'IPG820930LM3', contactoPrincipal: 'Ing. Daniel Alcántara', email: 'dalcantara@ipggolfo.mx', telefono: '229-888-9990', ciudad: 'Veracruz', estado: 'Veracruz', segmento: 'A', estatus: 'suspendido', fechaAlta: DateTime(2018, 8, 5), limiteCredito: 600000, diasCredito: 90, vendedorId: 'V10'),
  ];

  // ─── Productos ───────────────────────────────────────────────────────────────
  static final List<Producto> productos = [
    Producto(id: 'PRD01', clave: 'ELC-001', descripcion: 'Cable THW 12 AWG Blanco (por metro)', categoria: 'Conductores', unidad: 'MTO', precioLista: 18.50, costo: 11.20, stockDisponible: 2500, stockReservado: 320, estatus: 'activo'),
    Producto(id: 'PRD02', clave: 'ELC-002', descripcion: 'Cable THW 12 AWG Negro (por metro)', categoria: 'Conductores', unidad: 'MTO', precioLista: 18.50, costo: 11.20, stockDisponible: 2200, stockReservado: 280, estatus: 'activo'),
    Producto(id: 'PRD03', clave: 'ELC-003', descripcion: 'Cable THW 10 AWG Rojo (por metro)', categoria: 'Conductores', unidad: 'MTO', precioLista: 28.90, costo: 17.50, stockDisponible: 1800, stockReservado: 200, estatus: 'activo'),
    Producto(id: 'PRD04', clave: 'ELC-004', descripcion: 'Cable Duplex 2x10 AWG Acometida', categoria: 'Conductores', unidad: 'MTO', precioLista: 52.00, costo: 31.00, stockDisponible: 800, stockReservado: 100, estatus: 'activo'),
    Producto(id: 'PRD05', clave: 'ELC-005', descripcion: 'Cable Triplex 3x8 AWG Aluminio', categoria: 'Conductores', unidad: 'MTO', precioLista: 98.50, costo: 59.00, stockDisponible: 600, stockReservado: 80, estatus: 'activo'),
    Producto(id: 'PRD06', clave: 'INT-001', descripcion: 'Interruptor Termomagnético 1P 15A', categoria: 'Protección', unidad: 'PZA', precioLista: 185.00, costo: 112.00, stockDisponible: 450, stockReservado: 60, estatus: 'activo'),
    Producto(id: 'PRD07', clave: 'INT-002', descripcion: 'Interruptor Termomagnético 1P 30A', categoria: 'Protección', unidad: 'PZA', precioLista: 215.00, costo: 130.00, stockDisponible: 380, stockReservado: 45, estatus: 'activo'),
    Producto(id: 'PRD08', clave: 'INT-003', descripcion: 'Interruptor Termomagnético 2P 60A', categoria: 'Protección', unidad: 'PZA', precioLista: 520.00, costo: 315.00, stockDisponible: 220, stockReservado: 30, estatus: 'activo'),
    Producto(id: 'PRD09', clave: 'INT-004', descripcion: 'Guardamotor 3P 2.5-4A Manual', categoria: 'Protección', unidad: 'PZA', precioLista: 1250.00, costo: 750.00, stockDisponible: 85, stockReservado: 10, estatus: 'activo'),
    Producto(id: 'PRD10', clave: 'TAB-001', descripcion: 'Tablero Distribución 8 Cto. NEMA 1', categoria: 'Tableros', unidad: 'PZA', precioLista: 950.00, costo: 570.00, stockDisponible: 120, stockReservado: 18, estatus: 'activo'),
    Producto(id: 'PRD11', clave: 'TAB-002', descripcion: 'Tablero Distribución 24 Cto. NEMA 3R', categoria: 'Tableros', unidad: 'PZA', precioLista: 2850.00, costo: 1710.00, stockDisponible: 45, stockReservado: 8, estatus: 'activo'),
    Producto(id: 'PRD12', clave: 'TAB-003', descripcion: 'Centro de Carga 4 Cto. 60A Interior', categoria: 'Tableros', unidad: 'PZA', precioLista: 1480.00, costo: 890.00, stockDisponible: 68, stockReservado: 12, estatus: 'activo'),
    Producto(id: 'PRD13', clave: 'CON-001', descripcion: 'Conduit PVC Rígido 3/4" x 3m', categoria: 'Canalización', unidad: 'PZA', precioLista: 48.50, costo: 29.00, stockDisponible: 1200, stockReservado: 150, estatus: 'activo'),
    Producto(id: 'PRD14', clave: 'CON-002', descripcion: 'Conduit Flexible Metálico 1/2" (por metro)', categoria: 'Canalización', unidad: 'MTO', precioLista: 85.00, costo: 51.00, stockDisponible: 500, stockReservado: 60, estatus: 'activo'),
    Producto(id: 'PRD15', clave: 'CON-003', descripcion: 'Canaleta Plástica 40x25mm 2m Blanca', categoria: 'Canalización', unidad: 'PZA', precioLista: 125.00, costo: 75.00, stockDisponible: 350, stockReservado: 40, estatus: 'activo'),
    Producto(id: 'PRD16', clave: 'ILU-001', descripcion: 'Luminaria LED Industrial 150W IP65', categoria: 'Iluminación', unidad: 'PZA', precioLista: 2200.00, costo: 1320.00, stockDisponible: 95, stockReservado: 15, estatus: 'activo'),
    Producto(id: 'PRD17', clave: 'ILU-002', descripcion: 'Panel LED Empotrar 60x60 40W 6500K', categoria: 'Iluminación', unidad: 'PZA', precioLista: 850.00, costo: 510.00, stockDisponible: 180, stockReservado: 24, estatus: 'activo'),
    Producto(id: 'PRD18', clave: 'ILU-003', descripcion: 'Foco LED Spot 20W E27 Frío', categoria: 'Iluminación', unidad: 'PZA', precioLista: 85.00, costo: 51.00, stockDisponible: 800, stockReservado: 100, estatus: 'activo'),
    Producto(id: 'PRD19', clave: 'ILU-004', descripcion: 'Reflector LED Exterior 100W IP66', categoria: 'Iluminación', unidad: 'PZA', precioLista: 1650.00, costo: 990.00, stockDisponible: 110, stockReservado: 20, estatus: 'activo'),
    Producto(id: 'PRD20', clave: 'AUT-001', descripcion: 'Contactor 3P 25A Bobina 220V', categoria: 'Automatización', unidad: 'PZA', precioLista: 820.00, costo: 492.00, stockDisponible: 180, stockReservado: 22, estatus: 'activo'),
    Producto(id: 'PRD21', clave: 'AUT-002', descripcion: 'Relevador de Tiempo 24-240V 8 Amp', categoria: 'Automatización', unidad: 'PZA', precioLista: 485.00, costo: 291.00, stockDisponible: 95, stockReservado: 12, estatus: 'activo'),
    Producto(id: 'PRD22', clave: 'AUT-003', descripcion: 'PLC Siemens Logo! 8 12/24RCEo', categoria: 'Automatización', unidad: 'PZA', precioLista: 8500.00, costo: 5950.00, stockDisponible: 28, stockReservado: 4, estatus: 'activo'),
    Producto(id: 'PRD23', clave: 'AUT-004', descripcion: 'Variador de Frecuencia 5HP 220V', categoria: 'Automatización', unidad: 'PZA', precioLista: 12500.00, costo: 8750.00, stockDisponible: 22, stockReservado: 3, estatus: 'activo'),
    Producto(id: 'PRD24', clave: 'HER-001', descripcion: 'Multímetro Digital Fluke 117 TRMS', categoria: 'Herramientas', unidad: 'PZA', precioLista: 3800.00, costo: 2280.00, stockDisponible: 35, stockReservado: 5, estatus: 'activo'),
    Producto(id: 'PRD25', clave: 'HER-002', descripcion: 'Pinza Amperimétrica Fluke T5-1000', categoria: 'Herramientas', unidad: 'PZA', precioLista: 2150.00, costo: 1290.00, stockDisponible: 42, stockReservado: 6, estatus: 'activo'),
    Producto(id: 'PRD26', clave: 'SEG-001', descripcion: 'Sistema Pararrayos Franklin 15m Kit', categoria: 'Protección', unidad: 'KIT', precioLista: 4200.00, costo: 2520.00, stockDisponible: 18, stockReservado: 2, estatus: 'activo'),
    Producto(id: 'PRD27', clave: 'SEG-002', descripcion: 'UPS 1000VA 600W Torre con Batería', categoria: 'Protección', unidad: 'PZA', precioLista: 3500.00, costo: 2100.00, stockDisponible: 40, stockReservado: 8, estatus: 'activo'),
    Producto(id: 'PRD28', clave: 'MED-001', descripcion: 'Medidor de Energía Monofásico LCD', categoria: 'Medición', unidad: 'PZA', precioLista: 850.00, costo: 510.00, stockDisponible: 75, stockReservado: 10, estatus: 'activo'),
    Producto(id: 'PRD29', clave: 'MED-002', descripcion: 'Analizador de Redes Trifásico RS485', categoria: 'Medición', unidad: 'PZA', precioLista: 12800.00, costo: 7680.00, stockDisponible: 12, stockReservado: 2, estatus: 'agotado'),
    Producto(id: 'PRD30', clave: 'TRF-001', descripcion: 'Transformador de Aislamiento 5kVA', categoria: 'Transformadores', unidad: 'PZA', precioLista: 15500.00, costo: 10850.00, stockDisponible: 8, stockReservado: 1, estatus: 'descontinuado'),
  ];

  // ─── Cotizaciones ────────────────────────────────────────────────────────────
  static final List<Cotizacion> cotizaciones = [
    Cotizacion(id: 'COT-2026-0001', clienteId: 'CLI01', vendedorId: 'V01', fecha: DateTime(2026, 1, 5), fechaVigencia: DateTime(2026, 2, 5), estatus: 'convertida', subtotal: 148200.00, descuentoTotal: 7410.00, iva: 22876.80, total: 163666.80, condicionesPago: '60 días neto', notas: 'Proyecto eléctrico planta norte',
      lineas: [LineaDocumento(productoId: 'PRD01', descripcion: 'Cable THW 12 AWG Blanco', unidad: 'MTO', cantidad: 2000, precioUnitario: 18.50, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD10', descripcion: 'Tablero Distribución 8 Cto.', unidad: 'PZA', cantidad: 15, precioUnitario: 950.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD06', descripcion: 'Interruptor Termomagnético 1P 15A', unidad: 'PZA', cantidad: 80, precioUnitario: 185.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0002', clienteId: 'CLI04', vendedorId: 'V04', fecha: DateTime(2026, 1, 8), fechaVigencia: DateTime(2026, 2, 8), estatus: 'aprobada', subtotal: 218750.00, descuentoTotal: 10937.50, iva: 33084.00, total: 240896.50, condicionesPago: '90 días neto', notas: 'Expansión línea de ensamble',
      lineas: [LineaDocumento(productoId: 'PRD22', descripcion: 'PLC Siemens Logo! 8', unidad: 'PZA', cantidad: 5, precioUnitario: 8500.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD23', descripcion: 'Variador de Frecuencia 5HP', unidad: 'PZA', cantidad: 12, precioUnitario: 12500.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0003', clienteId: 'CLI12', vendedorId: 'V07', fecha: DateTime(2026, 1, 10), fechaVigencia: DateTime(2026, 2, 10), estatus: 'convertida', subtotal: 92500.00, descuentoTotal: 0.00, iva: 14800.00, total: 107300.00, condicionesPago: '90 días neto',
      lineas: [LineaDocumento(productoId: 'PRD08', descripcion: 'Interruptor Termomagnético 2P 60A', unidad: 'PZA', cantidad: 50, precioUnitario: 520.00, descuentoPct: 0.0), LineaDocumento(productoId: 'PRD20', descripcion: 'Contactor 3P 25A', unidad: 'PZA', cantidad: 40, precioUnitario: 820.00, descuentoPct: 0.0)]),
    Cotizacion(id: 'COT-2026-0004', clienteId: 'CLI14', vendedorId: 'V01', fecha: DateTime(2026, 1, 12), fechaVigencia: DateTime(2026, 3, 12), estatus: 'enviada', subtotal: 325000.00, descuentoTotal: 16250.00, iva: 49560.00, total: 358310.00, condicionesPago: '90 días neto', notas: 'Licitación mantenimiento eléctrico 2026',
      lineas: [LineaDocumento(productoId: 'PRD03', descripcion: 'Cable THW 10 AWG Rojo', unidad: 'MTO', cantidad: 3000, precioUnitario: 28.90, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD07', descripcion: 'Interruptor Termomagnético 1P 30A', unidad: 'PZA', cantidad: 200, precioUnitario: 215.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD11', descripcion: 'Tablero 24 Cto. NEMA 3R', unidad: 'PZA', cantidad: 10, precioUnitario: 2850.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0005', clienteId: 'CLI09', vendedorId: 'V07', fecha: DateTime(2026, 1, 15), fechaVigencia: DateTime(2026, 2, 15), estatus: 'convertida', subtotal: 176000.00, descuentoTotal: 8800.00, iva: 26752.00, total: 193952.00, condicionesPago: '60 días neto',
      lineas: [LineaDocumento(productoId: 'PRD16', descripcion: 'Luminaria LED Industrial 150W', unidad: 'PZA', cantidad: 50, precioUnitario: 2200.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD17', descripcion: 'Panel LED 60x60 40W', unidad: 'PZA', cantidad: 80, precioUnitario: 850.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0006', clienteId: 'CLI18', vendedorId: 'V04', fecha: DateTime(2026, 1, 18), fechaVigencia: DateTime(2026, 2, 18), estatus: 'aprobada', subtotal: 98500.00, descuentoTotal: 4925.00, iva: 14967.20, total: 108542.20, condicionesPago: '60 días neto',
      lineas: [LineaDocumento(productoId: 'PRD05', descripcion: 'Cable Triplex 3x8 AWG', unidad: 'MTO', cantidad: 500, precioUnitario: 98.50, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD13', descripcion: 'Conduit PVC 3/4"', unidad: 'PZA', cantidad: 200, precioUnitario: 48.50, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0007', clienteId: 'CLI13', vendedorId: 'V08', fecha: DateTime(2026, 1, 20), fechaVigencia: DateTime(2026, 2, 20), estatus: 'rechazada', subtotal: 45000.00, descuentoTotal: 0.00, iva: 7200.00, total: 52200.00, condicionesPago: '30 días neto', notas: 'Cliente solicitó cambio de especificaciones',
      lineas: [LineaDocumento(productoId: 'PRD27', descripcion: 'UPS 1000VA 600W', unidad: 'PZA', cantidad: 10, precioUnitario: 3500.00, descuentoPct: 0.0), LineaDocumento(productoId: 'PRD24', descripcion: 'Multímetro Fluke 117', unidad: 'PZA', cantidad: 5, precioUnitario: 3800.00, descuentoPct: 0.0)]),
    Cotizacion(id: 'COT-2026-0008', clienteId: 'CLI07', vendedorId: 'V03', fecha: DateTime(2026, 1, 22), fechaVigencia: DateTime(2026, 2, 22), estatus: 'convertida', subtotal: 72450.00, descuentoTotal: 3622.50, iva: 11013.12, total: 79840.62, condicionesPago: '60 días neto',
      lineas: [LineaDocumento(productoId: 'PRD02', descripcion: 'Cable THW 12 AWG Negro', unidad: 'MTO', cantidad: 1500, precioUnitario: 18.50, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD15', descripcion: 'Canaleta Plástica 40x25mm', unidad: 'PZA', cantidad: 100, precioUnitario: 125.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0009', clienteId: 'CLI15', vendedorId: 'V06', fecha: DateTime(2026, 1, 25), fechaVigencia: DateTime(2026, 3, 25), estatus: 'enviada', subtotal: 412000.00, descuentoTotal: 20600.00, iva: 62624.00, total: 454024.00, condicionesPago: '90 días neto', notas: 'Proyecto iluminación parque central',
      lineas: [LineaDocumento(productoId: 'PRD19', descripcion: 'Reflector LED Exterior 100W', unidad: 'PZA', cantidad: 120, precioUnitario: 1650.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD16', descripcion: 'Luminaria LED Industrial 150W', unidad: 'PZA', cantidad: 80, precioUnitario: 2200.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0010', clienteId: 'CLI11', vendedorId: 'V10', fecha: DateTime(2026, 2, 1), fechaVigencia: DateTime(2026, 3, 1), estatus: 'borrador', subtotal: 58000.00, descuentoTotal: 0.00, iva: 9280.00, total: 67280.00, condicionesPago: '60 días neto',
      lineas: [LineaDocumento(productoId: 'PRD09', descripcion: 'Guardamotor 3P 2.5-4A', unidad: 'PZA', cantidad: 20, precioUnitario: 1250.00, descuentoPct: 0.0), LineaDocumento(productoId: 'PRD21', descripcion: 'Relevador de Tiempo', unidad: 'PZA', cantidad: 40, precioUnitario: 485.00, descuentoPct: 0.0)]),
    Cotizacion(id: 'COT-2026-0011', clienteId: 'CLI03', vendedorId: 'V04', fecha: DateTime(2026, 2, 3), fechaVigencia: DateTime(2026, 3, 3), estatus: 'enviada', subtotal: 38750.00, descuentoTotal: 1937.50, iva: 5892.00, total: 42704.50, condicionesPago: '30 días neto',
      lineas: [LineaDocumento(productoId: 'PRD06', descripcion: 'Interruptor Termomagnético 1P 15A', unidad: 'PZA', cantidad: 100, precioUnitario: 185.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD12', descripcion: 'Centro de Carga 4 Cto.', unidad: 'PZA', cantidad: 10, precioUnitario: 1480.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0012', clienteId: 'CLI20', vendedorId: 'V05', fecha: DateTime(2026, 2, 5), fechaVigencia: DateTime(2026, 3, 5), estatus: 'aprobada', subtotal: 156000.00, descuentoTotal: 7800.00, iva: 23712.00, total: 171912.00, condicionesPago: '60 días neto',
      lineas: [LineaDocumento(productoId: 'PRD04', descripcion: 'Cable Duplex 2x10 AWG', unidad: 'MTO', cantidad: 1000, precioUnitario: 52.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD14', descripcion: 'Conduit Flexible Metálico 1/2"', unidad: 'MTO', cantidad: 400, precioUnitario: 85.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0013', clienteId: 'CLI02', vendedorId: 'V01', fecha: DateTime(2026, 2, 8), fechaVigencia: DateTime(2026, 3, 8), estatus: 'borrador', subtotal: 87200.00, descuentoTotal: 0.00, iva: 13952.00, total: 101152.00, condicionesPago: '60 días neto',
      lineas: [LineaDocumento(productoId: 'PRD08', descripcion: 'Interruptor Termomagnético 2P 60A', unidad: 'PZA', cantidad: 80, precioUnitario: 520.00, descuentoPct: 0.0), LineaDocumento(productoId: 'PRD26', descripcion: 'Sistema Pararrayos Franklin', unidad: 'KIT', cantidad: 5, precioUnitario: 4200.00, descuentoPct: 0.0)]),
    Cotizacion(id: 'COT-2026-0014', clienteId: 'CLI17', vendedorId: 'V03', fecha: DateTime(2026, 2, 10), fechaVigencia: DateTime(2026, 3, 10), estatus: 'enviada', subtotal: 225000.00, descuentoTotal: 11250.00, iva: 34200.00, total: 247950.00, condicionesPago: '60 días neto', notas: 'Equipamiento taller de servicio',
      lineas: [LineaDocumento(productoId: 'PRD23', descripcion: 'Variador de Frecuencia 5HP', unidad: 'PZA', cantidad: 8, precioUnitario: 12500.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD24', descripcion: 'Multímetro Fluke 117', unidad: 'PZA', cantidad: 10, precioUnitario: 3800.00, descuentoPct: 5.0)]),
    Cotizacion(id: 'COT-2026-0015', clienteId: 'CLI24', vendedorId: 'V09', fecha: DateTime(2026, 2, 12), fechaVigencia: DateTime(2026, 3, 12), estatus: 'borrador', subtotal: 62500.00, descuentoTotal: 0.00, iva: 10000.00, total: 72500.00, condicionesPago: '60 días neto',
      lineas: [LineaDocumento(productoId: 'PRD22', descripcion: 'PLC Siemens Logo! 8', unidad: 'PZA', cantidad: 4, precioUnitario: 8500.00, descuentoPct: 0.0), LineaDocumento(productoId: 'PRD28', descripcion: 'Medidor de Energía Monofásico', unidad: 'PZA', cantidad: 20, precioUnitario: 850.00, descuentoPct: 0.0)]),
  ];

  // ─── Órdenes de Venta ────────────────────────────────────────────────────────
  static final List<OrdenVenta> ordenesVenta = [
    OrdenVenta(id: 'OV-2026-0001', cotizacionId: 'COT-2026-0001', clienteId: 'CLI01', vendedorId: 'V01', fecha: DateTime(2026, 1, 8), fechaEntregaCompromiso: DateTime(2026, 1, 22), estatus: 'completada', estatusEnvio: 'entregado', subtotal: 148200.00, descuentoTotal: 7410.00, iva: 22876.80, total: 163666.80, notas: 'Entrega en almacén planta norte',
      lineas: [LineaDocumento(productoId: 'PRD01', descripcion: 'Cable THW 12 AWG Blanco', unidad: 'MTO', cantidad: 2000, precioUnitario: 18.50, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD10', descripcion: 'Tablero Distribución 8 Cto.', unidad: 'PZA', cantidad: 15, precioUnitario: 950.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD06', descripcion: 'Interruptor Termomagnético 1P 15A', unidad: 'PZA', cantidad: 80, precioUnitario: 185.00, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0002', cotizacionId: 'COT-2026-0003', clienteId: 'CLI12', vendedorId: 'V07', fecha: DateTime(2026, 1, 13), fechaEntregaCompromiso: DateTime(2026, 1, 28), estatus: 'completada', estatusEnvio: 'entregado', subtotal: 92500.00, descuentoTotal: 0.00, iva: 14800.00, total: 107300.00,
      lineas: [LineaDocumento(productoId: 'PRD08', descripcion: 'Interruptor Termomagnético 2P 60A', unidad: 'PZA', cantidad: 50, precioUnitario: 520.00, descuentoPct: 0.0), LineaDocumento(productoId: 'PRD20', descripcion: 'Contactor 3P 25A', unidad: 'PZA', cantidad: 40, precioUnitario: 820.00, descuentoPct: 0.0)]),
    OrdenVenta(id: 'OV-2026-0003', cotizacionId: 'COT-2026-0005', clienteId: 'CLI09', vendedorId: 'V07', fecha: DateTime(2026, 1, 17), fechaEntregaCompromiso: DateTime(2026, 2, 5), estatus: 'completada', estatusEnvio: 'entregado', subtotal: 176000.00, descuentoTotal: 8800.00, iva: 26752.00, total: 193952.00,
      lineas: [LineaDocumento(productoId: 'PRD16', descripcion: 'Luminaria LED Industrial 150W', unidad: 'PZA', cantidad: 50, precioUnitario: 2200.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD17', descripcion: 'Panel LED 60x60 40W', unidad: 'PZA', cantidad: 80, precioUnitario: 850.00, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0004', cotizacionId: 'COT-2026-0008', clienteId: 'CLI07', vendedorId: 'V03', fecha: DateTime(2026, 1, 24), fechaEntregaCompromiso: DateTime(2026, 2, 10), estatus: 'completada', estatusEnvio: 'entregado', subtotal: 72450.00, descuentoTotal: 3622.50, iva: 11013.12, total: 79840.62,
      lineas: [LineaDocumento(productoId: 'PRD02', descripcion: 'Cable THW 12 AWG Negro', unidad: 'MTO', cantidad: 1500, precioUnitario: 18.50, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD15', descripcion: 'Canaleta Plástica 40x25mm', unidad: 'PZA', cantidad: 100, precioUnitario: 125.00, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0005', cotizacionId: 'COT-2026-0002', clienteId: 'CLI04', vendedorId: 'V04', fecha: DateTime(2026, 1, 10), fechaEntregaCompromiso: DateTime(2026, 2, 14), estatus: 'en_proceso', estatusEnvio: 'preparando', subtotal: 218750.00, descuentoTotal: 10937.50, iva: 33084.00, total: 240896.50, notas: 'Entrega por etapas según programa de producción',
      lineas: [LineaDocumento(productoId: 'PRD22', descripcion: 'PLC Siemens Logo! 8', unidad: 'PZA', cantidad: 5, precioUnitario: 8500.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD23', descripcion: 'Variador de Frecuencia 5HP', unidad: 'PZA', cantidad: 12, precioUnitario: 12500.00, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0006', cotizacionId: 'COT-2026-0006', clienteId: 'CLI18', vendedorId: 'V04', fecha: DateTime(2026, 1, 20), fechaEntregaCompromiso: DateTime(2026, 2, 5), estatus: 'completada', estatusEnvio: 'entregado', subtotal: 98500.00, descuentoTotal: 4925.00, iva: 14967.20, total: 108542.20,
      lineas: [LineaDocumento(productoId: 'PRD05', descripcion: 'Cable Triplex 3x8 AWG', unidad: 'MTO', cantidad: 500, precioUnitario: 98.50, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD13', descripcion: 'Conduit PVC 3/4"', unidad: 'PZA', cantidad: 200, precioUnitario: 48.50, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0007', clienteId: 'CLI14', vendedorId: 'V01', fecha: DateTime(2026, 1, 28), fechaEntregaCompromiso: DateTime(2026, 2, 20), estatus: 'en_proceso', estatusEnvio: 'enviado', subtotal: 186500.00, descuentoTotal: 9325.00, iva: 28347.20, total: 205522.20, notas: 'Primera parte del contrato anual',
      lineas: [LineaDocumento(productoId: 'PRD07', descripcion: 'Interruptor Termomagnético 1P 30A', unidad: 'PZA', cantidad: 300, precioUnitario: 215.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD11', descripcion: 'Tablero 24 Cto. NEMA 3R', unidad: 'PZA', cantidad: 12, precioUnitario: 2850.00, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0008', cotizacionId: 'COT-2026-0012', clienteId: 'CLI20', vendedorId: 'V05', fecha: DateTime(2026, 2, 6), fechaEntregaCompromiso: DateTime(2026, 2, 25), estatus: 'pendiente', estatusEnvio: 'pendiente', subtotal: 156000.00, descuentoTotal: 7800.00, iva: 23712.00, total: 171912.00,
      lineas: [LineaDocumento(productoId: 'PRD04', descripcion: 'Cable Duplex 2x10 AWG', unidad: 'MTO', cantidad: 1000, precioUnitario: 52.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD14', descripcion: 'Conduit Flexible Metálico 1/2"', unidad: 'MTO', cantidad: 400, precioUnitario: 85.00, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0009', clienteId: 'CLI05', vendedorId: 'V06', fecha: DateTime(2026, 2, 10), fechaEntregaCompromiso: DateTime(2026, 3, 1), estatus: 'pendiente', estatusEnvio: 'pendiente', subtotal: 112000.00, descuentoTotal: 5600.00, iva: 17024.00, total: 123424.00,
      lineas: [LineaDocumento(productoId: 'PRD17', descripcion: 'Panel LED 60x60 40W', unidad: 'PZA', cantidad: 60, precioUnitario: 850.00, descuentoPct: 5.0), LineaDocumento(productoId: 'PRD18', descripcion: 'Foco LED Spot 20W E27', unidad: 'PZA', cantidad: 200, precioUnitario: 85.00, descuentoPct: 5.0)]),
    OrdenVenta(id: 'OV-2026-0010', clienteId: 'CLI08', vendedorId: 'V07', fecha: DateTime(2026, 2, 12), fechaEntregaCompromiso: DateTime(2026, 2, 28), estatus: 'cancelada', estatusEnvio: 'pendiente', subtotal: 42500.00, descuentoTotal: 0.00, iva: 6800.00, total: 49300.00, notas: 'Cancelada por recorte presupuestal',
      lineas: [LineaDocumento(productoId: 'PRD27', descripcion: 'UPS 1000VA 600W', unidad: 'PZA', cantidad: 8, precioUnitario: 3500.00, descuentoPct: 0.0), LineaDocumento(productoId: 'PRD28', descripcion: 'Medidor de Energía Monofásico', unidad: 'PZA', cantidad: 10, precioUnitario: 850.00, descuentoPct: 0.0)]),
  ];

  // ─── Facturas ────────────────────────────────────────────────────────────────
  static final List<Factura> facturas = [
    Factura(id: 'FAC-2026-0001', ordenVentaId: 'OV-2026-0001', clienteId: 'CLI01', fecha: DateTime(2026, 1, 9), fechaVencimiento: DateTime(2026, 3, 10), estatus: 'pagada', subtotal: 140790.00, iva: 22526.40, total: 163316.40, saldoPendiente: 0.00, uuid: '6A1F2B3C-4D5E-6F7A-8B9C-0D1E2F3A4B5C'),
    Factura(id: 'FAC-2026-0002', ordenVentaId: 'OV-2026-0002', clienteId: 'CLI12', fecha: DateTime(2026, 1, 14), fechaVencimiento: DateTime(2026, 4, 14), estatus: 'pagada', subtotal: 92500.00, iva: 14800.00, total: 107300.00, saldoPendiente: 0.00, uuid: '7B2G3C4D-5E6F-7A8B-9C0D-1E2F3A4B5C6D'),
    Factura(id: 'FAC-2026-0003', ordenVentaId: 'OV-2026-0003', clienteId: 'CLI09', fecha: DateTime(2026, 1, 18), fechaVencimiento: DateTime(2026, 3, 19), estatus: 'parcial', subtotal: 167200.00, iva: 26752.00, total: 193952.00, saldoPendiente: 96976.00, uuid: '8C3H4D5E-6F7A-8B9C-0D1E-2F3A4B5C6D7E'),
    Factura(id: 'FAC-2026-0004', ordenVentaId: 'OV-2026-0004', clienteId: 'CLI07', fecha: DateTime(2026, 1, 25), fechaVencimiento: DateTime(2026, 3, 26), estatus: 'emitida', subtotal: 68827.50, iva: 11013.12, total: 79840.62, saldoPendiente: 79840.62, uuid: '9D4I5E6F-7A8B-9C0D-1E2F-3A4B5C6D7E8F'),
    Factura(id: 'FAC-2026-0005', ordenVentaId: 'OV-2026-0005', clienteId: 'CLI04', fecha: DateTime(2026, 1, 11), fechaVencimiento: DateTime(2026, 4, 11), estatus: 'emitida', subtotal: 207812.50, iva: 33250.00, total: 241062.50, saldoPendiente: 241062.50, uuid: 'AE5J6F7A-8B9C-0D1E-2F3A-4B5C6D7E8F9A'),
    Factura(id: 'FAC-2026-0006', ordenVentaId: 'OV-2026-0006', clienteId: 'CLI18', fecha: DateTime(2026, 1, 21), fechaVencimiento: DateTime(2026, 3, 22), estatus: 'pagada', subtotal: 93575.00, iva: 14972.00, total: 108547.00, saldoPendiente: 0.00, uuid: 'BF6K7A8B-9C0D-1E2F-3A4B-5C6D7E8F9A0B'),
    Factura(id: 'FAC-2026-0007', ordenVentaId: 'OV-2026-0007', clienteId: 'CLI14', fecha: DateTime(2026, 1, 29), fechaVencimiento: DateTime(2026, 4, 29), estatus: 'emitida', subtotal: 177175.00, iva: 28348.00, total: 205523.00, saldoPendiente: 205523.00, uuid: 'CG7L8B9C-0D1E-2F3A-4B5C-6D7E8F9A0B1C'),
    Factura(id: 'FAC-2026-0008', ordenVentaId: 'OV-2026-0008', clienteId: 'CLI20', fecha: DateTime(2026, 2, 7), fechaVencimiento: DateTime(2026, 4, 8), estatus: 'emitida', subtotal: 148200.00, iva: 23712.00, total: 171912.00, saldoPendiente: 171912.00, uuid: 'DH8M9C0D-1E2F-3A4B-5C6D-7E8F9A0B1C2D'),
    // Facturas vencidas (para dashboard de alertas)
    Factura(id: 'FAC-2025-0085', ordenVentaId: 'OV-2025-0085', clienteId: 'CLI11', fecha: DateTime(2025, 11, 15), fechaVencimiento: DateTime(2026, 1, 14), estatus: 'vencida', subtotal: 78000.00, iva: 12480.00, total: 90480.00, saldoPendiente: 90480.00, uuid: 'EI9N0D1E-2F3A-4B5C-6D7E-8F9A0B1C2D3E'),
    Factura(id: 'FAC-2025-0091', ordenVentaId: 'OV-2025-0091', clienteId: 'CLI25', fecha: DateTime(2025, 10, 20), fechaVencimiento: DateTime(2026, 1, 18), estatus: 'vencida', subtotal: 145000.00, iva: 23200.00, total: 168200.00, saldoPendiente: 168200.00, uuid: 'FJ0O1E2F-3A4B-5C6D-7E8F-9A0B1C2D3E4F'),
    Factura(id: 'FAC-2025-0078', ordenVentaId: 'OV-2025-0078', clienteId: 'CLI02', fecha: DateTime(2025, 12, 1), fechaVencimiento: DateTime(2026, 1, 31), estatus: 'vencida', subtotal: 62500.00, iva: 10000.00, total: 72500.00, saldoPendiente: 72500.00),
    Factura(id: 'FAC-2025-0096', ordenVentaId: 'OV-2025-0096', clienteId: 'CLI16', fecha: DateTime(2025, 12, 28), fechaVencimiento: DateTime(2026, 1, 28), estatus: 'cancelada', subtotal: 28500.00, iva: 4560.00, total: 33060.00, saldoPendiente: 0.00),
  ];

  // ─── Pagos ───────────────────────────────────────────────────────────────────
  static final List<Pago> pagos = [
    Pago(id: 'PAG-2026-0001', facturaId: 'FAC-2026-0001', clienteId: 'CLI01', fecha: DateTime(2026, 2, 10), monto: 163316.40, formaPago: 'transferencia', referencia: 'TRF-20260210-081234', notas: 'Pago total factura 0001'),
    Pago(id: 'PAG-2026-0002', facturaId: 'FAC-2026-0002', clienteId: 'CLI12', fecha: DateTime(2026, 2, 8), monto: 107300.00, formaPago: 'transferencia', referencia: 'TRF-20260208-092345'),
    Pago(id: 'PAG-2026-0003', facturaId: 'FAC-2026-0003', clienteId: 'CLI09', fecha: DateTime(2026, 2, 5), monto: 96976.00, formaPago: 'cheque', referencia: 'CHQ-00459821', notas: 'Primer pago 50%'),
    Pago(id: 'PAG-2026-0004', facturaId: 'FAC-2026-0006', clienteId: 'CLI18', fecha: DateTime(2026, 2, 12), monto: 108547.00, formaPago: 'transferencia', referencia: 'TRF-20260212-103456'),
    Pago(id: 'PAG-2026-0005', facturaId: 'FAC-2025-0085', clienteId: 'CLI11', fecha: DateTime(2025, 12, 20), monto: 45240.00, formaPago: 'transferencia', referencia: 'TRF-20251220-114567', notas: 'Abono parcial'),
    Pago(id: 'PAG-2026-0006', facturaId: 'FAC-2026-0007', clienteId: 'CLI14', fecha: DateTime(2026, 2, 15), monto: 100000.00, formaPago: 'transferencia', referencia: 'TRF-20260215-125678', notas: 'Anticipo 50% por contrato'),
    Pago(id: 'PAG-2026-0007', facturaId: 'FAC-2026-0002', clienteId: 'CLI12', fecha: DateTime(2026, 2, 1), monto: 53650.00, formaPago: 'transferencia', referencia: 'TRF-20260201-136789', notas: 'Pago anticipado'),
    Pago(id: 'PAG-2026-0008', facturaId: 'FAC-2025-0078', clienteId: 'CLI02', fecha: DateTime(2026, 1, 15), monto: 36250.00, formaPago: 'cheque', referencia: 'CHQ-00461542', notas: 'Abono parcial 50%'),
  ];

  // ─── Notas de Crédito ────────────────────────────────────────────────────────
  static final List<NotaCredito> notasCredito = [
    NotaCredito(id: 'NC-2026-0001', facturaId: 'FAC-2026-0001', clienteId: 'CLI01', fecha: DateTime(2026, 1, 28), monto: 5800.00, motivo: 'devolucion', estatus: 'aplicada'),
    NotaCredito(id: 'NC-2026-0002', facturaId: 'FAC-2026-0003', clienteId: 'CLI09', fecha: DateTime(2026, 2, 3), monto: 3480.00, motivo: 'descuento', estatus: 'vigente'),
    NotaCredito(id: 'NC-2025-0018', facturaId: 'FAC-2025-0085', clienteId: 'CLI11', fecha: DateTime(2026, 1, 10), monto: 9048.00, motivo: 'error_factura', estatus: 'aplicada'),
    NotaCredito(id: 'NC-2026-0003', facturaId: 'FAC-2026-0004', clienteId: 'CLI07', fecha: DateTime(2026, 2, 14), monto: 1596.81, motivo: 'devolucion', estatus: 'vigente'),
    NotaCredito(id: 'NC-2025-0020', facturaId: 'FAC-2025-0091', clienteId: 'CLI25', fecha: DateTime(2026, 1, 22), monto: 16820.00, motivo: 'otro', estatus: 'cancelada'),
    NotaCredito(id: 'NC-2026-0004', facturaId: 'FAC-2026-0006', clienteId: 'CLI18', fecha: DateTime(2026, 2, 18), monto: 2170.94, motivo: 'descuento', estatus: 'vigente'),
  ];

  // ─── Envíos ──────────────────────────────────────────────────────────────────
  static final List<Envio> envios = [
    Envio(id: 'ENV-2026-0001', ordenVentaId: 'OV-2026-0001', clienteId: 'CLI01', fechaEnvio: DateTime(2026, 1, 16), fechaEntrega: DateTime(2026, 1, 20), transportista: 'propio', guia: 'NXO-2026-0001', estatus: 'entregado', destinatario: 'Ing. Rafael Domínguez', direccion: 'Av. Industrial Norte 2850, PIIT, Monterrey, N.L.'),
    Envio(id: 'ENV-2026-0002', ordenVentaId: 'OV-2026-0002', clienteId: 'CLI12', fechaEnvio: DateTime(2026, 1, 22), fechaEntrega: DateTime(2026, 1, 26), transportista: 'estafeta', guia: 'EST-9940128475', estatus: 'entregado', destinatario: 'Dr. Ernesto Lastra', direccion: 'Blvd. Petroquímica Km 12, Villahermosa, Tab.'),
    Envio(id: 'ENV-2026-0003', ordenVentaId: 'OV-2026-0003', clienteId: 'CLI09', fechaEnvio: DateTime(2026, 1, 30), fechaEntrega: DateTime(2026, 2, 4), transportista: 'dhl', guia: 'DHL-1234567890', estatus: 'entregado', destinatario: 'Lic. Carmen Espinosa', direccion: 'Calle 80 No. 489, Colonia Jesús Carranza, Mérida, Yuc.'),
    Envio(id: 'ENV-2026-0004', ordenVentaId: 'OV-2026-0004', clienteId: 'CLI07', fechaEnvio: DateTime(2026, 2, 5), fechaEntrega: DateTime(2026, 2, 9), transportista: 'fedex', guia: 'FDX-773928401562', estatus: 'entregado', destinatario: 'Ing. Héctor Bravo', direccion: 'Av. Juárez Sur 3200, Puebla, Pue.'),
    Envio(id: 'ENV-2026-0005', ordenVentaId: 'OV-2026-0005', clienteId: 'CLI04', fechaEnvio: DateTime(2026, 2, 8), transportista: 'propio', guia: 'NXO-2026-0005', estatus: 'en_ruta', destinatario: 'Arq. Sofía Medina', direccion: 'Parque Industrial Celaya Norte, Celaya, Gto.'),
    Envio(id: 'ENV-2026-0006', ordenVentaId: 'OV-2026-0006', clienteId: 'CLI18', fechaEnvio: DateTime(2026, 2, 1), fechaEntrega: DateTime(2026, 2, 3), transportista: 'propio', guia: 'NXO-2026-0006', estatus: 'entregado', destinatario: 'Ing. Óscar Navarrete', direccion: 'Parque Industrial Silao, Silao, Gto.'),
    Envio(id: 'ENV-2026-0007', ordenVentaId: 'OV-2026-0007', clienteId: 'CLI14', fechaEnvio: DateTime(2026, 2, 14), transportista: 'estafeta', guia: 'EST-9940138596', estatus: 'en_ruta', destinatario: 'Ing. Roberto Suárez', direccion: 'CFE Suministro Norte, Av. Madero 100, Monterrey, N.L.'),
    Envio(id: 'ENV-2026-0008', ordenVentaId: 'OV-2026-0003', clienteId: 'CLI09', fechaEnvio: DateTime(2026, 1, 17), fechaEntrega: DateTime(2026, 1, 17), transportista: 'dhl', guia: 'DHL-9874561230', estatus: 'incidencia', destinatario: 'Lic. Carmen Espinosa', direccion: 'Almacén auxiliar Mérida Norte'),
  ];

  // ─── Eventos de Auditoría (150 eventos generados) ────────────────────────────
  static final List<EventoAuditoria> auditoria = _generarAuditoria();

  static List<EventoAuditoria> _generarAuditoria() {
    // 20 eventos reales detallados
    final base = [
      EventoAuditoria(id: 'AUD-001', timestamp: DateTime(2026, 2, 18, 9, 15, 32), usuario: 'Gloria Martínez', modulo: 'cotizaciones', accion: 'crear', descripcion: 'Nueva cotización COT-2026-0015 para Empresas del Centro', referencia: 'COT-2026-0015', ip: '192.168.1.45'),
      EventoAuditoria(id: 'AUD-002', timestamp: DateTime(2026, 2, 18, 9, 28, 11), usuario: 'Carlos Mendoza', modulo: 'cotizaciones', accion: 'editar', descripcion: 'Cotización COT-2026-0013 actualizada con nuevas condiciones de pago', referencia: 'COT-2026-0013', ip: '192.168.1.22'),
      EventoAuditoria(id: 'AUD-003', timestamp: DateTime(2026, 2, 17, 14, 45, 55), usuario: 'Andrés Ruiz', modulo: 'clientes', accion: 'crear', descripcion: 'Cliente CLI22 Servicio de Mantenimiento Industrial dado de alta', referencia: 'CLI22', ip: '192.168.1.38'),
      EventoAuditoria(id: 'AUD-004', timestamp: DateTime(2026, 2, 17, 11, 10, 22), usuario: 'María García', modulo: 'ordenes_venta', accion: 'crear', descripcion: 'Orden de venta OV-2026-0009 generada para Inmobiliaria Cumbres', referencia: 'OV-2026-0009', ip: '192.168.1.31'),
      EventoAuditoria(id: 'AUD-005', timestamp: DateTime(2026, 2, 17, 10, 30, 44), usuario: 'admin', modulo: 'facturas', accion: 'cancelar', descripcion: 'Factura FAC-2025-0096 cancelada por solicitud del cliente', referencia: 'FAC-2025-0096', ip: '192.168.1.10'),
      EventoAuditoria(id: 'AUD-006', timestamp: DateTime(2026, 2, 15, 16, 22, 18), usuario: 'Patricia Vega', modulo: 'cotizaciones', accion: 'aprobar', descripcion: 'Cotización COT-2026-0012 aprobada por el cliente', referencia: 'COT-2026-0012', ip: '192.168.1.29'),
      EventoAuditoria(id: 'AUD-007', timestamp: DateTime(2026, 2, 15, 9, 5, 33), usuario: 'admin', modulo: 'usuarios', accion: 'crear', descripcion: 'Usuario USR008 Lic. Sofía Contreras creado con rol finanzas', referencia: 'USR008', ip: '192.168.1.10'),
      EventoAuditoria(id: 'AUD-008', timestamp: DateTime(2026, 2, 14, 15, 48, 27), usuario: 'Gloria Martínez', modulo: 'pagos', accion: 'crear', descripcion: 'Pago PAG-2026-0006 registrado: anticipo CLI14 por \$100,000', referencia: 'PAG-2026-0006', ip: '192.168.1.45'),
      EventoAuditoria(id: 'AUD-009', timestamp: DateTime(2026, 2, 14, 11, 33, 51), usuario: 'Luis Hernández', modulo: 'ordenes_venta', accion: 'cancelar', descripcion: 'OV-2026-0010 cancelada, recorte presupuestal Hospital Regional Sur', referencia: 'OV-2026-0010', ip: '192.168.1.27'),
      EventoAuditoria(id: 'AUD-010', timestamp: DateTime(2026, 2, 12, 10, 15, 8), usuario: 'Andrés Ruiz', modulo: 'notas_credito', accion: 'crear', descripcion: 'Nota de crédito NC-2026-0004 generada por descuento retroactivo', referencia: 'NC-2026-0004', ip: '192.168.1.38'),
      EventoAuditoria(id: 'AUD-011', timestamp: DateTime(2026, 2, 12, 8, 58, 42), usuario: 'Gloria Martínez', modulo: 'pagos', accion: 'crear', descripcion: 'Pago PAG-2026-0004 registrado: FAC-2026-0006 liquidada', referencia: 'PAG-2026-0004', ip: '192.168.1.45'),
      EventoAuditoria(id: 'AUD-012', timestamp: DateTime(2026, 2, 10, 17, 20, 15), usuario: 'Gloria Martínez', modulo: 'pagos', accion: 'crear', descripcion: 'Pago PAG-2026-0001 registrado: FAC-2026-0001 liquidada completamente', referencia: 'PAG-2026-0001', ip: '192.168.1.45'),
      EventoAuditoria(id: 'AUD-013', timestamp: DateTime(2026, 2, 8, 14, 11, 30), usuario: 'Carlos Mendoza', modulo: 'cotizaciones', accion: 'crear', descripcion: 'Borrador COT-2026-0013 iniciado para Grupo Industrial Laguna', referencia: 'COT-2026-0013', ip: '192.168.1.22'),
      EventoAuditoria(id: 'AUD-014', timestamp: DateTime(2026, 2, 8, 9, 40, 55), usuario: 'Gloria Martínez', modulo: 'pagos', accion: 'crear', descripcion: 'Pago PAG-2026-0002 registrado: FAC-2026-0002 liquidada', referencia: 'PAG-2026-0002', ip: '192.168.1.45'),
      EventoAuditoria(id: 'AUD-015', timestamp: DateTime(2026, 2, 7, 12, 5, 22), usuario: 'Roberto Pérez', modulo: 'ordenes_venta', accion: 'crear', descripcion: 'OV-2026-0008 generada desde cotización aprobada COT-2026-0012', referencia: 'OV-2026-0008', ip: '192.168.1.35'),
      EventoAuditoria(id: 'AUD-016', timestamp: DateTime(2026, 2, 6, 11, 18, 40), usuario: 'María García', modulo: 'ordenes_venta', accion: 'crear', descripcion: 'OV-2026-0008 autorizada, programada para entrega 25-Feb-2026', referencia: 'OV-2026-0008', ip: '192.168.1.31'),
      EventoAuditoria(id: 'AUD-017', timestamp: DateTime(2026, 2, 5, 16, 35, 10), usuario: 'Luis Hernández', modulo: 'pagos', accion: 'crear', descripcion: 'Pago PAG-2026-0003 registrado: abono 50% FAC-2026-0003', referencia: 'PAG-2026-0003', ip: '192.168.1.27'),
      EventoAuditoria(id: 'AUD-018', timestamp: DateTime(2026, 2, 3, 10, 22, 17), usuario: 'Luis Hernández', modulo: 'notas_credito', accion: 'crear', descripcion: 'Nota de crédito NC-2026-0002 generada: descuento por volumen CLI09', referencia: 'NC-2026-0002', ip: '192.168.1.27'),
      EventoAuditoria(id: 'AUD-019', timestamp: DateTime(2026, 2, 1, 9, 45, 5), usuario: 'Gloria Martínez', modulo: 'envios', accion: 'crear', descripcion: 'Envío ENV-2026-0006 registrado: entrega exitosa Parque Industrial Silao', referencia: 'ENV-2026-0006', ip: '192.168.1.45'),
      EventoAuditoria(id: 'AUD-020', timestamp: DateTime(2026, 1, 29, 15, 30, 28), usuario: 'Carlos Mendoza', modulo: 'facturas', accion: 'crear', descripcion: 'Factura FAC-2026-0007 emitida a CFE Suministro Básico Norte', referencia: 'FAC-2026-0007', ip: '192.168.1.22'),
    ];

    // Templates para generar eventos adicionales hasta 150
    final usuarios2 = ['Carlos Mendoza', 'Gloria Martínez', 'María García', 'Roberto Pérez', 'Andrés Ruiz', 'Patricia Vega', 'Luis Hernández', 'admin'];
    final ips    = ['192.168.1.10', '192.168.1.22', '192.168.1.27', '192.168.1.29', '192.168.1.31', '192.168.1.35', '192.168.1.38', '192.168.1.45'];
    final plantillas = <Map<String, String>>[
      {'modulo': 'cotizaciones', 'accion': 'crear',    'tpl': 'Cotización COT-2026-{n} generada para cliente'},
      {'modulo': 'cotizaciones', 'accion': 'editar',   'tpl': 'Cotización COT-2026-{n} modificada: ajuste de precios'},
      {'modulo': 'cotizaciones', 'accion': 'aprobar',  'tpl': 'Cotización COT-2026-{n} aprobada y convertida a OV'},
      {'modulo': 'ordenes_venta','accion': 'crear',    'tpl': 'Orden OV-2026-{n} generada desde cotización aprobada'},
      {'modulo': 'ordenes_venta','accion': 'editar',   'tpl': 'Orden OV-2026-{n} actualizada: cambio de fecha entrega'},
      {'modulo': 'facturas',     'accion': 'crear',    'tpl': 'Factura FAC-2026-{n} emitida al cliente'},
      {'modulo': 'facturas',     'accion': 'editar',   'tpl': 'Factura FAC-2026-{n} corregida: RFC actualizado'},
      {'modulo': 'pagos',        'accion': 'crear',    'tpl': 'Pago PAG-2026-{n} registrado por transferencia bancaria'},
      {'modulo': 'clientes',     'accion': 'editar',   'tpl': 'Cliente CLI{n} actualizado: límite de crédito modificado'},
      {'modulo': 'clientes',     'accion': 'crear',    'tpl': 'Nuevo cliente CLI{n} dado de alta en el sistema'},
      {'modulo': 'inventario',   'accion': 'editar',   'tpl': 'Ajuste de inventario PRD{n}: stock actualizado por conteo'},
      {'modulo': 'envios',       'accion': 'crear',    'tpl': 'Envío ENV-2026-{n} registrado con transportista asignado'},
      {'modulo': 'envios',       'accion': 'editar',   'tpl': 'Envío ENV-2026-{n} actualizado: entrega confirmada'},
      {'modulo': 'notas_credito','accion': 'crear',    'tpl': 'Nota de crédito NC-2026-{n} emitida por devolución parcial'},
      {'modulo': 'vendedores',   'accion': 'editar',   'tpl': 'Vendedor V{n} actualizado: meta mensual revisada'},
      {'modulo': 'configuracion','accion': 'editar',   'tpl': 'Parámetros del sistema actualizados por administrador'},
      {'modulo': 'usuarios',     'accion': 'editar',   'tpl': 'Usuario USR{n} actualizado: permisos modificados'},
      {'modulo': 'usuarios',     'accion': 'eliminar', 'tpl': 'Sesión cerrada forzosamente para usuario USR{n}'},
      {'modulo': 'cotizaciones', 'accion': 'eliminar', 'tpl': 'Cotización COT-2026-{n} eliminada: enviada por error'},
      {'modulo': 'ordenes_venta','accion': 'cancelar', 'tpl': 'Orden OV-2026-{n} cancelada por cliente'},
    ];

    final extra = <EventoAuditoria>[];
    // Generar desde Enero 2026 hacia atrás hasta completar 150
    var baseDate = DateTime(2026, 1, 28, 18, 0, 0);
    for (var i = 0; i < 130; i++) {
      final idx   = i % plantillas.length;
      final uIdx  = i % usuarios2.length;
      final num   = (i + 21).toString().padLeft(3, '0');
      final nRef  = ((i % 80) + 1).toString().padLeft(2, '0');
      final p     = plantillas[idx];
      final desc  = p['tpl']!.replaceAll('{n}', nRef);
      final ref   = '${p['modulo']!.toUpperCase()}-{$nRef}';
      baseDate    = baseDate.subtract(Duration(hours: 2 + (i % 6), minutes: i % 59));
      extra.add(EventoAuditoria(
        id: 'AUD-$num',
        timestamp: baseDate,
        usuario: usuarios2[uIdx],
        modulo: p['modulo']!,
        accion: p['accion']!,
        descripcion: desc,
        referencia: ref,
        ip: ips[uIdx],
      ));
    }

    final all = [...base, ...extra];
    all.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return all;
  }

  // ─── Usuarios del Sistema ────────────────────────────────────────────────────
  static final List<UsuarioSistema> usuarios = [
    UsuarioSistema(id: 'USR001', nombre: 'Administrador Sistema', email: 'admin@nexo.mx', rol: 'admin', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 18, 9, 0, 0), permisos: ['*']),
    UsuarioSistema(id: 'USR002', nombre: 'Ing. Alejandro Vidal', email: 'avidal@nexo.mx', rol: 'gerente', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 17, 18, 45, 0), permisos: ['dashboard', 'cotizaciones', 'ordenes_venta', 'clientes', 'vendedores', 'facturas', 'cuentas_cobrar', 'reportes', 'margenes']),
    UsuarioSistema(id: 'USR003', nombre: 'Gloria Martínez Rueda', email: 'g.martinez@nexo.mx', rol: 'finanzas', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 18, 8, 55, 0), permisos: ['facturas', 'cuentas_cobrar', 'pagos', 'notas_credito', 'reportes']),
    UsuarioSistema(id: 'USR004', nombre: 'Carlos Mendoza Ríos', email: 'c.mendoza@nexo.mx', rol: 'vendedor', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 18, 9, 20, 0), permisos: ['cotizaciones', 'clientes', 'ordenes_venta']),
    UsuarioSistema(id: 'USR005', nombre: 'María García Torres', email: 'm.garcia@nexo.mx', rol: 'vendedor', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 17, 16, 30, 0), permisos: ['cotizaciones', 'clientes', 'ordenes_venta']),
    UsuarioSistema(id: 'USR006', nombre: 'Roberto Pérez Gómez', email: 'r.perez@nexo.mx', rol: 'operaciones', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 18, 7, 45, 0), permisos: ['ordenes_venta', 'inventario', 'envios']),
    UsuarioSistema(id: 'USR007', nombre: 'Andrés Ruiz Peña', email: 'a.ruiz@nexo.mx', rol: 'vendedor', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 17, 17, 10, 0), permisos: ['cotizaciones', 'clientes', 'ordenes_venta']),
    UsuarioSistema(id: 'USR008', nombre: 'Lic. Sofía Contreras', email: 's.contreras@nexo.mx', rol: 'finanzas', estatus: 'activo', ultimoAcceso: DateTime(2026, 2, 15, 14, 20, 0), permisos: ['facturas', 'cuentas_cobrar', 'pagos', 'notas_credito']),
  ];

  // ─── Series Mensuales (últimos 12 meses para gráficas) ──────────────────────
  static final List<PuntoMensual> ventasMensuales = [
    PuntoMensual(mes: 'Mar', anio: 2025, ventas: 1285000, cobrado: 980000, cotizaciones: 48, margenPct: 32.1),
    PuntoMensual(mes: 'Abr', anio: 2025, ventas: 1420000, cobrado: 1180000, cotizaciones: 54, margenPct: 31.8),
    PuntoMensual(mes: 'May', anio: 2025, ventas: 1650000, cobrado: 1390000, cotizaciones: 61, margenPct: 33.4),
    PuntoMensual(mes: 'Jun', anio: 2025, ventas: 1380000, cobrado: 1250000, cotizaciones: 50, margenPct: 30.9),
    PuntoMensual(mes: 'Jul', anio: 2025, ventas: 1720000, cobrado: 1480000, cotizaciones: 65, margenPct: 32.7),
    PuntoMensual(mes: 'Ago', anio: 2025, ventas: 1540000, cobrado: 1320000, cotizaciones: 58, margenPct: 31.5),
    PuntoMensual(mes: 'Sep', anio: 2025, ventas: 1890000, cobrado: 1650000, cotizaciones: 72, margenPct: 33.8),
    PuntoMensual(mes: 'Oct', anio: 2025, ventas: 2150000, cobrado: 1850000, cotizaciones: 80, margenPct: 34.2),
    PuntoMensual(mes: 'Nov', anio: 2025, ventas: 1980000, cobrado: 1720000, cotizaciones: 74, margenPct: 33.1),
    PuntoMensual(mes: 'Dic', anio: 2025, ventas: 2380000, cobrado: 1980000, cotizaciones: 88, margenPct: 34.8),
    PuntoMensual(mes: 'Ene', anio: 2026, ventas: 1580000, cobrado: 1280000, cotizaciones: 42, margenPct: 32.5),
    PuntoMensual(mes: 'Feb', anio: 2026, ventas: 892340, cobrado: 720000, cotizaciones: 18, margenPct: 31.8),
  ];

  // ─── Ventas por Vendedor — mes actual (Feb 2026) ─────────────────────────────
  static final List<Map<String, dynamic>> ventasPorVendedor = [
    {'id': 'V01', 'nombre': 'C. Mendoza', 'ventas': 205522.20, 'meta': 800000},
    {'id': 'V03', 'nombre': 'R. Pérez', 'ventas': 171912.00, 'meta': 950000},
    {'id': 'V04', 'nombre': 'M. García', 'ventas': 241062.50, 'meta': 720000},
    {'id': 'V05', 'nombre': 'J. Torres', 'ventas': 171912.00, 'meta': 600000},
    {'id': 'V06', 'nombre': 'P. Vega', 'ventas': 123424.00, 'meta': 750000},
    {'id': 'V07', 'nombre': 'L. Hernández', 'ventas': 49300.00, 'meta': 580000},
    {'id': 'V08', 'nombre': 'G. Martínez', 'ventas': 52200.00, 'meta': 1000000},
    {'id': 'V09', 'nombre': 'A. Ruiz', 'ventas': 72500.00, 'meta': 850000},
  ];

  // ─── Helpers: búsqueda rápida por ID ────────────────────────────────────────
  static Cliente? clienteById(String id) =>
      clientes.where((c) => c.id == id).firstOrNull;

  static Vendedor? vendedorById(String id) =>
      vendedores.where((v) => v.id == id).firstOrNull;

  static Producto? productoById(String id) =>
      productos.where((p) => p.id == id).firstOrNull;

  // ─── KPIs rápidos para Dashboard ────────────────────────────────────────────
  static double get ventasMesActual =>
      facturas.where((f) => f.fecha.month == 2 && f.fecha.year == 2026).fold(0.0, (sum, f) => sum + f.total);

  static double get cobradoMesActual =>
      pagos.where((p) => p.fecha.month == 2 && p.fecha.year == 2026).fold(0.0, (sum, p) => sum + p.monto);

  static double get saldoVencidoTotal =>
      facturas.where((f) => f.estatus == 'vencida').fold(0.0, (sum, f) => sum + f.saldoPendiente);

  static int get cotizacionesActivas =>
      cotizaciones.where((c) => c.estatus == 'enviada' || c.estatus == 'aprobada' || c.estatus == 'borrador').length;

  static int get ordenesEnProceso =>
      ordenesVenta.where((o) => o.estatus == 'pendiente' || o.estatus == 'en_proceso').length;

  static double get margenPromedioPct {
    final activos = productos.where((p) => p.estatus == 'activo').toList();
    if (activos.isEmpty) return 0;
    return activos.fold(0.0, (sum, p) => sum + p.margenPct) / activos.length;
  }
}
