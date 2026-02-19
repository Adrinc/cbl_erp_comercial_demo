import 'package:go_router/go_router.dart';

import 'package:nethive_neo/pages/pages.dart';
import 'package:nethive_neo/services/navigation_service.dart';

/// Router ERP Gestión Comercial — Distribuidora Nexo S.A. de C.V.
/// Todas las rutas usan NoTransitionPage (sin animaciones de transición).
final GoRouter router = GoRouter(
  navigatorKey: NavigationService.navigatorKey,
  initialLocation: '/',
  errorBuilder: (context, state) => const PageNotFoundPage(),
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainContainerPage(child: child),
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (c, s) => const NoTransitionPage(child: DashboardPage()),
        ),
        GoRoute(
          path: '/cotizaciones',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: CotizacionesPage()),
        ),
        GoRoute(
          path: '/ordenes-venta',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: OrdenesVentaPage()),
        ),
        GoRoute(
          path: '/clientes',
          pageBuilder: (c, s) => const NoTransitionPage(child: ClientesPage()),
        ),
        GoRoute(
          path: '/vendedores',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: VendedoresPage()),
        ),
        GoRoute(
          path: '/facturas',
          pageBuilder: (c, s) => const NoTransitionPage(child: FacturasPage()),
        ),
        GoRoute(
          path: '/cuentas-por-cobrar',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: CuentasPorCobrarPage()),
        ),
        GoRoute(
          path: '/pagos',
          pageBuilder: (c, s) => const NoTransitionPage(child: PagosPage()),
        ),
        GoRoute(
          path: '/notas-credito',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: NotasCreditoPage()),
        ),
        GoRoute(
          path: '/inventario',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: InventarioPage()),
        ),
        GoRoute(
          path: '/envios',
          pageBuilder: (c, s) => const NoTransitionPage(child: EnviosPage()),
        ),
        GoRoute(
          path: '/reportes',
          pageBuilder: (c, s) => const NoTransitionPage(child: ReportesPage()),
        ),
        GoRoute(
          path: '/margenes',
          pageBuilder: (c, s) => const NoTransitionPage(child: MargenesPage()),
        ),
        GoRoute(
          path: '/configuracion',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: ConfiguracionPage()),
        ),
        GoRoute(
          path: '/usuarios',
          pageBuilder: (c, s) => const NoTransitionPage(child: UsuariosPage()),
        ),
        GoRoute(
          path: '/auditoria',
          pageBuilder: (c, s) => const NoTransitionPage(child: AuditoriaPage()),
        ),
      ],
    ),
  ],
);
