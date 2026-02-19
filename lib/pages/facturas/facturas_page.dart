// lib/pages/facturas/facturas_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/providers/providers.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class FacturasPage extends StatefulWidget {
  const FacturasPage({super.key});
  @override
  State<FacturasPage> createState() => _FacturasPageState();
}

class _FacturasPageState extends State<FacturasPage> {
  PlutoGridStateManager? _sm;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FacturaProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    return Consumer<FacturaProvider>(
      builder: (context, prov, _) {
        return ColoredBox(
          color: t.background,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Text('Facturas', style: AppTheme.h1(t)),
              ),
              const SizedBox(height: 16),
              // ── KPI cards ───────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    _kpiCard(t, 'Total Facturado', prov.totalFacturado, t.info,
                            Icons.receipt_long_outlined)
                        .animate()
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                    const SizedBox(width: 12),
                    _kpiCard(t, 'Total Cobrado', prov.totalCobrado, t.success,
                            Icons.check_circle_outline)
                        .animate(delay: 80.ms)
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                    const SizedBox(width: 12),
                    _kpiCard(t, 'Saldo Pendiente', prov.totalSaldoPendiente,
                            t.error, Icons.warning_amber_outlined)
                        .animate(delay: 160.ms)
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // ── Filtros ─────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _filtros(context, t, prov),
              ),
              const SizedBox(height: 12),
              // ── Grid / Cards ─────────────────────────────────────────────────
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
  Widget _buildMobileList(AppThemeData t, FacturaProvider prov) {
    final lista = prov.filtroEstatus == 'todos'
        ? MockData.facturas
        : MockData.facturas
            .where((f) => f.estatus == prov.filtroEstatus)
            .toList();
    if (lista.isEmpty) {
      return Center(child: Text('Sin facturas', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final f = lista[i];
        final cliente = MockData.clienteById(f.clienteId);
        return MobileInfoCard(
          t: t,
          title: f.id,
          subtitle: cliente?.razonSocial ?? f.clienteId,
          badge: _badge(f.estatus, t),
          fields: [
            ('OV', f.ordenVentaId),
            ('UUID', f.uuid ?? '—'),
            ('Fecha', _fmtDate(f.fecha)),
            ('Vencimiento', _fmtDate(f.fechaVencimiento)),
            ('Total MXN', moneyFormat(f.total)),
            ('Saldo MXN', moneyFormat(f.saldoPendiente)),
          ],
        );
      },
    );
  }

  String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  // ─── KPI card ─────────────────────────────────────────────────────────────
  Widget _kpiCard(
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

  // ─── Filtros chips ────────────────────────────────────────────────────────
  Widget _filtros(BuildContext ctx, AppThemeData t, FacturaProvider prov) {
    const chips = [
      'todos',
      'emitida',
      'parcial',
      'pagada',
      'vencida',
      'cancelada'
    ];
    final labels = {
      'todos': 'Todos',
      'emitida': 'Emitida',
      'parcial': 'Parcial',
      'pagada': 'Pagada',
      'vencida': 'Vencida',
      'cancelada': 'Cancelada',
    };
    return Wrap(
      spacing: 8,
      children: chips.map((c) {
        final active = prov.filtroEstatus == c;
        return FilterChip(
          label: Text(labels[c]!),
          selected: active,
          onSelected: (_) => ctx.read<FacturaProvider>().setFiltro(c),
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
          title: 'Folio',
          field: 'id',
          type: PlutoColumnType.text(),
          width: 130,
        ),
        PlutoColumn(
          title: 'UUID',
          field: 'uuid',
          type: PlutoColumnType.text(),
          width: 150,
        ),
        PlutoColumn(
          title: 'Cliente',
          field: 'cliente',
          type: PlutoColumnType.text(),
          width: 200,
        ),
        PlutoColumn(
          title: 'OV',
          field: 'ov',
          type: PlutoColumnType.text(),
          width: 130,
        ),
        PlutoColumn(
          title: 'Fecha',
          field: 'fecha',
          type: PlutoColumnType.text(),
          width: 100,
        ),
        PlutoColumn(
          title: 'Vencimiento',
          field: 'vencimiento',
          type: PlutoColumnType.text(),
          width: 110,
        ),
        PlutoColumn(
          title: 'Total MXN',
          field: 'total',
          type: PlutoColumnType.number(),
          width: 130,
          formatter: (v) => moneyFormat((v as num).toDouble()),
        ),
        PlutoColumn(
          title: 'Saldo MXN',
          field: 'saldo',
          type: PlutoColumnType.number(),
          width: 130,
          formatter: (v) => moneyFormat((v as num).toDouble()),
        ),
        PlutoColumn(
          title: 'Estatus',
          field: 'estatus',
          type: PlutoColumnType.text(),
          width: 110,
          renderer: (ctx) => Align(
            alignment: Alignment.centerLeft,
            child: _badge(ctx.cell.value.toString(), t),
          ),
        ),
        PlutoColumn(
          title: '',
          field: '_obj',
          type: PlutoColumnType.text(),
          width: 0,
          hide: true,
        ),
      ];

  // ─── Badge ────────────────────────────────────────────────────────────────
  Widget _badge(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'emitida' => (t.info, t.infoSoft, 'Emitida'),
      'parcial' => (t.warning, t.warningSoft, 'Parcial'),
      'pagada' => (t.success, t.successSoft, 'Pagada'),
      'vencida' => (t.error, t.errorSoft, 'Vencida'),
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
          autoSizeMode: PlutoAutoSizeMode.scale,
        ),
      );
}
