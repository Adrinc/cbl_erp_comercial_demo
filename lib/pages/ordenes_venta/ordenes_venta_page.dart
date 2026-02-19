// lib/pages/ordenes_venta/ordenes_venta_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/providers/providers.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class OrdenesVentaPage extends StatefulWidget {
  const OrdenesVentaPage({super.key});
  @override
  State<OrdenesVentaPage> createState() => _OrdenesVentaPageState();
}

class _OrdenesVentaPageState extends State<OrdenesVentaPage> {
  PlutoGridStateManager? _sm;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrdenVentaProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    return Consumer<OrdenVentaProvider>(
      builder: (context, prov, _) {
        return ColoredBox(
          color: t.background,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Órdenes de Venta', style: AppTheme.h1(t)),
                    const SizedBox(height: 2),
                    Text(
                        '${prov.totalOrdenes} órdenes  •  ${prov.enProceso} en proceso  •  ${prov.completadas} completadas',
                        style:
                            AppTheme.label(t).copyWith(color: t.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // ── KPI cards ───────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    _kpi(t, 'Valor Total OVs', prov.valorTotal, t.info,
                            Icons.receipt_long_outlined)
                        .animate()
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                    const SizedBox(width: 12),
                    _kpi(t, 'Valor en Proceso', prov.valorEnProceso, t.warning,
                            Icons.sync_outlined)
                        .animate(delay: 80.ms)
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                    const SizedBox(width: 12),
                    _kpiInt(t, 'En Proceso / Pendientes', prov.enProceso,
                            t.indigo, Icons.pending_actions_outlined)
                        .animate(delay: 160.ms)
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // ── Filtros chips ───────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _filtros(context, t, prov),
              ),
              const SizedBox(height: 12),
              // ── Grid / Cards ─────────────────────────────────────────────
              Expanded(
                child: isMobile
                    ? _buildMobileList(t, prov)
                    : Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                        child: Container(
                          decoration: AppTheme.tableDecoration(t),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: PlutoGrid(
                              columns: _columns(t),
                              rows: prov.rows,
                              onLoaded: (e) {
                                _sm = e.stateManager;
                                _sm!.setShowColumnFilter(false);
                              },
                              configuration: _gridConfig(t),
                              createFooter: (sm) {
                                sm.setPageSize(20, notify: false);
                                return PlutoPagination(sm);
                              },
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─── Mobile list ──────────────────────────────────────────────────────────
  Widget _buildMobileList(AppThemeData t, OrdenVentaProvider prov) {
    final lista = prov.filtroEstatus == 'todos'
        ? MockData.ordenesVenta
        : MockData.ordenesVenta
            .where((o) => o.estatus == prov.filtroEstatus)
            .toList();
    if (lista.isEmpty) {
      return Center(child: Text('Sin órdenes', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final o = lista[i];
        final cliente = MockData.clienteById(o.clienteId);
        final vendedor = MockData.vendedorById(o.vendedorId);
        return MobileInfoCard(
          t: t,
          title: o.id,
          subtitle: cliente?.razonSocial ?? o.clienteId,
          badge: _badge(o.estatus, t),
          badge2: _badgeEnvio(o.estatusEnvio, t),
          fields: [
            ('COT Origen', o.cotizacionId ?? '—'),
            ('Vendedor', vendedor?.nombre ?? o.vendedorId),
            ('Fecha', _fmt(o.fecha)),
            ('F. Entrega', _fmt(o.fechaEntregaCompromiso)),
            ('Total MXN', moneyFormat(o.total)),
          ],
        );
      },
    );
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  // ─── KPI monetario ────────────────────────────────────────────────────────
  Widget _kpi(
      AppThemeData t, String label, double value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration(t),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTheme.label(t)),
                  const SizedBox(height: 4),
                  Text(moneyFormat(value),
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: t.textPrimary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── KPI entero ───────────────────────────────────────────────────────────
  Widget _kpiInt(
      AppThemeData t, String label, int value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration(t),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: AppTheme.label(t),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text('$value',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: t.textPrimary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Filtros ──────────────────────────────────────────────────────────────
  Widget _filtros(BuildContext ctx, AppThemeData t, OrdenVentaProvider prov) {
    const chips = [
      'todos',
      'pendiente',
      'en_proceso',
      'parcial',
      'completada',
      'cancelada'
    ];
    final labels = {
      'todos': 'Todos',
      'pendiente': 'Pendiente',
      'en_proceso': 'En Proceso',
      'parcial': 'Parcial',
      'completada': 'Completada',
      'cancelada': 'Cancelada',
    };
    return Wrap(
      spacing: 8,
      children: chips.map((c) {
        final active = prov.filtroEstatus == c;
        return FilterChip(
          label: Text(labels[c]!),
          selected: active,
          onSelected: (_) => ctx.read<OrdenVentaProvider>().setFiltro(c),
          selectedColor: t.primary.withValues(alpha: 0.14),
          backgroundColor: t.surface,
          side: BorderSide(color: active ? t.primary : t.border),
          labelStyle: TextStyle(
            color: active ? t.primary : t.textSecondary,
            fontSize: 12,
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
          ),
        );
      }).toList(),
    );
  }

  // ─── Columnas ─────────────────────────────────────────────────────────────
  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
            title: 'Folio OV',
            field: 'id',
            type: PlutoColumnType.text(),
            width: 150),
        PlutoColumn(
            title: 'COT Origen',
            field: 'cot',
            type: PlutoColumnType.text(),
            width: 150),
        PlutoColumn(
            title: 'Cliente',
            field: 'cliente',
            type: PlutoColumnType.text(),
            width: 200),
        PlutoColumn(
            title: 'Vendedor',
            field: 'vendedor',
            type: PlutoColumnType.text(),
            width: 160),
        PlutoColumn(
            title: 'Fecha',
            field: 'fecha',
            type: PlutoColumnType.text(),
            width: 100),
        PlutoColumn(
            title: 'Entrega',
            field: 'entrega',
            type: PlutoColumnType.text(),
            width: 100),
        PlutoColumn(
          title: 'Total MXN',
          field: 'total',
          type: PlutoColumnType.number(),
          width: 140,
          formatter: (v) => moneyFormat((v as num).toDouble()),
        ),
        PlutoColumn(
          title: 'Estatus',
          field: 'estatus',
          type: PlutoColumnType.text(),
          width: 120,
          renderer: (ctx) => Align(
            alignment: Alignment.centerLeft,
            child: _badge(ctx.cell.value.toString(), t),
          ),
        ),
        PlutoColumn(
          title: 'Envío',
          field: 'est_envio',
          type: PlutoColumnType.text(),
          width: 110,
          renderer: (ctx) => Align(
            alignment: Alignment.centerLeft,
            child: _badgeEnvio(ctx.cell.value.toString(), t),
          ),
        ),
        PlutoColumn(
            title: '',
            field: '_obj',
            type: PlutoColumnType.text(),
            width: 0,
            hide: true),
      ];

  // ─── Badge estatus OV ─────────────────────────────────────────────────────
  Widget _badge(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'pendiente' => (t.warning, t.warningSoft, 'Pendiente'),
      'en_proceso' => (t.info, t.infoSoft, 'En Proceso'),
      'parcial' => (t.indigo, t.indigoSoft, 'Parcial'),
      'completada' => (t.success, t.successSoft, 'Completada'),
      'cancelada' => (t.neutral, t.border, 'Cancelada'),
      _ => (t.neutral, t.border, estatus),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
      ),
      child: Text(lbl, style: AppTheme.badgeText(fg)),
    );
  }

  // ─── Badge estatus envío ──────────────────────────────────────────────────
  Widget _badgeEnvio(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'pendiente' => (t.neutral, t.border, 'Pendiente'),
      'preparando' => (t.warning, t.warningSoft, 'Preparando'),
      'enviado' => (t.info, t.infoSoft, 'Enviado'),
      'entregado' => (t.success, t.successSoft, 'Entregado'),
      _ => (t.neutral, t.border, estatus),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
      ),
      child: Text(lbl, style: AppTheme.badgeText(fg)),
    );
  }

  // ─── Config grid ──────────────────────────────────────────────────────────
  PlutoGridConfiguration _gridConfig(AppThemeData t) => PlutoGridConfiguration(
        style: PlutoGridStyleConfig(
          gridBackgroundColor: t.surface,
          rowColor: t.surface,
          oddRowColor: t.background,
          borderColor: t.border,
          gridBorderColor: Colors.transparent,
          activatedBorderColor: t.primary,
          columnTextStyle: AppTheme.tableHeader(t),
          cellTextStyle: AppTheme.tableData(t),
        ),
        columnSize: const PlutoGridColumnSizeConfig(
            autoSizeMode: PlutoAutoSizeMode.scale),
      );
}
