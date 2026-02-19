// lib/pages/vendedores/vendedores_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/functions/asset_helper.dart';

/// Mes de referencia para el demo: febrero 2026
const int _mesRef = 2;
const int _anioRef = 2026;

class VendedoresPage extends StatefulWidget {
  const VendedoresPage({super.key});
  @override
  State<VendedoresPage> createState() => _VendedoresPageState();
}

class _VendedoresPageState extends State<VendedoresPage> {
  PlutoGridStateManager? _sm;
  String _filtroEstatus = 'todos';

  // ─── Cálculos por vendedor ────────────────────────────────────────────────
  double _ventasMes(String vendedorId) => MockData.ordenesVenta
      .where((o) =>
          o.vendedorId == vendedorId &&
          o.fecha.month == _mesRef &&
          o.fecha.year == _anioRef &&
          o.estatus != 'cancelada')
      .fold(0.0, (s, o) => s + o.total);

  double _comision(Vendedor v) => _ventasMes(v.id) * v.comisionPct / 100;

  double _cumplimiento(Vendedor v) => v.metaMensual > 0
      ? (_ventasMes(v.id) / v.metaMensual * 100).clamp(0, 999)
      : 0;

  // ─── KPIs globales ────────────────────────────────────────────────────────
  int get _totalVendedores => MockData.vendedores.length;
  int get _activos =>
      MockData.vendedores.where((v) => v.estatus == 'activo').length;
  double get _ventasTotalesMes =>
      MockData.vendedores.fold(0.0, (s, v) => s + _ventasMes(v.id));
  double get _comisionesTotales =>
      MockData.vendedores.fold(0.0, (s, v) => s + _comision(v));

  // ─── Vendadores filtrados + ordenados por ventas desc ─────────────────────
  List<Vendedor> get _filtrados {
    var lista = MockData.vendedores.where((v) {
      if (_filtroEstatus != 'todos' && v.estatus != _filtroEstatus)
        return false;
      return true;
    }).toList();
    lista.sort((a, b) => _ventasMes(b.id).compareTo(_ventasMes(a.id)));
    return lista;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    final vendedores = _filtrados;

    return ColoredBox(
      color: t.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────────────────────────
            Text('Vendedores & Comisiones', style: AppTheme.h1(t)),
            const SizedBox(height: 2),
            Text('Desempeño de $_totalVendedores vendedores  •  Mes: Feb 2026',
                style: AppTheme.label(t).copyWith(color: t.textSecondary)),
            const SizedBox(height: 20),
            // ── KPI cards ───────────────────────────────────────────────────
            Row(
              children: [
                _kpi(t, 'Vendedores Activos', '$_activos', t.success,
                        Icons.people_outline)
                    .animate()
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.1, end: 0, duration: 300.ms),
                const SizedBox(width: 12),
                _kpiMoney(t, 'Ventas del Mes', _ventasTotalesMes, t.info,
                        Icons.trending_up)
                    .animate(delay: 80.ms)
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.1, end: 0, duration: 300.ms),
                const SizedBox(width: 12),
                _kpiMoney(t, 'Comisiones Generadas', _comisionesTotales,
                        t.indigo, Icons.percent)
                    .animate(delay: 160.ms)
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.1, end: 0, duration: 300.ms),
              ],
            ),
            const SizedBox(height: 20),
            // ── Filtro estatus ───────────────────────────────────────────────
            Row(
              children: [
                _chipFiltro(t, 'Todos', 'todos'),
                const SizedBox(width: 8),
                _chipFiltro(t, 'Activos', 'activo'),
                const SizedBox(width: 8),
                _chipFiltro(t, 'Inactivos', 'inactivo'),
              ],
            ),
            const SizedBox(height: 20),
            // ── Cards ranking ────────────────────────────────────────────────
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 380,
                mainAxisExtent: 200,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: vendedores.length,
              itemBuilder: (_, i) {
                final v = vendedores[i];
                final ventas = _ventasMes(v.id);
                final pct = _cumplimiento(v);
                final comision = _comision(v);
                return _vendedorCard(t, v, ventas, pct, comision, i + 1)
                    .animate(delay: Duration(milliseconds: i * 60))
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.1, end: 0, duration: 300.ms);
              },
            ),
            const SizedBox(height: 24),
            // ── Tabla detallada (solo desktop) ────────────────────────────────
            if (!isMobile) ...[
              Text('Detalle de Desempeño', style: AppTheme.h2(t)),
              const SizedBox(height: 12),
              Container(
                height: 420,
                decoration: AppTheme.tableDecoration(t),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: PlutoGrid(
                    columns: _columns(t),
                    rows: _buildRows(t),
                    onLoaded: (e) {
                      _sm = e.stateManager;
                      _sm!.setShowColumnFilter(false);
                    },
                    configuration: _gridConfig(t),
                    createFooter: (sm) {
                      sm.setPageSize(15, notify: false);
                      return PlutoPagination(sm);
                    },
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ─── Chip filtro ──────────────────────────────────────────────────────────
  Widget _chipFiltro(AppThemeData t, String label, String value) {
    final active = _filtroEstatus == value;
    return FilterChip(
      label: Text(label),
      selected: active,
      onSelected: (_) => setState(() {
        _filtroEstatus = value;
      }),
      selectedColor: t.primary.withValues(alpha: 0.14),
      backgroundColor: t.surface,
      side: BorderSide(color: active ? t.primary : t.border),
      labelStyle: TextStyle(
        color: active ? t.primary : t.textSecondary,
        fontSize: 12,
        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
      ),
    );
  }

  // ─── Vendedor card ────────────────────────────────────────────────────────
  Widget _vendedorCard(AppThemeData t, Vendedor v, double ventas, double pct,
      double comision, int rank) {
    final cumplido = pct >= 100;
    final barColor = pct >= 100 ? t.success : (pct >= 70 ? t.warning : t.error);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(t),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nombre + rank
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: t.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text('$rank',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: t.primary)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(v.nombre,
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: t.textPrimary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    Text(
                        '${v.zona}  •  ${v.comisionPct.toStringAsFixed(1)}% comisión',
                        style: TextStyle(fontSize: 11, color: t.textSecondary)),
                  ],
                ),
              ),
              if (v.estatus == 'inactivo')
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                      color: t.border, borderRadius: BorderRadius.circular(4)),
                  child: Text('Inactivo',
                      style: TextStyle(fontSize: 10, color: t.neutral)),
                ),
            ],
          ),
          const SizedBox(height: 14),
          // Ventas vs meta
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Ventas mes',
                  style: TextStyle(fontSize: 11, color: t.textSecondary)),
              Text(moneyFormat(ventas),
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: t.textPrimary)),
            ],
          ),
          const SizedBox(height: 6),
          // Barra de progreso
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (pct / 100).clamp(0.0, 1.0),
              backgroundColor: t.border,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Meta: ${moneyFormat(v.metaMensual)}',
                  style: TextStyle(fontSize: 10, color: t.textSecondary)),
              Text('${pct.toStringAsFixed(0)}%',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: barColor)),
            ],
          ),
          const Spacer(),
          // Comisión
          Row(
            children: [
              Icon(Icons.payments_outlined,
                  size: 14, color: cumplido ? t.success : t.textSecondary),
              const SizedBox(width: 4),
              Text('Comisión: ',
                  style: TextStyle(fontSize: 11, color: t.textSecondary)),
              Text(moneyFormat(comision),
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: cumplido ? t.success : t.indigo)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── KPI ──────────────────────────────────────────────────────────────────
  Widget _kpi(
      AppThemeData t, String label, String value, Color color, IconData icon) {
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
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTheme.label(t), softWrap: true),
                  const SizedBox(height: 4),
                  Text(value,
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

  Widget _kpiMoney(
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
                  borderRadius: BorderRadius.circular(10)),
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

  // ─── Rows tabla ───────────────────────────────────────────────────────────
  List<PlutoRow> _buildRows(AppThemeData t) => _filtrados.map((v) {
        final ventas = _ventasMes(v.id);
        final pct = _cumplimiento(v);
        final comision = _comision(v);
        return PlutoRow(cells: {
          'nombre': PlutoCell(value: v.nombre),
          'zona': PlutoCell(value: v.zona),
          'meta': PlutoCell(value: v.metaMensual),
          'ventas': PlutoCell(value: ventas),
          'pct': PlutoCell(value: pct),
          'comision': PlutoCell(value: comision),
          'estatus': PlutoCell(value: v.estatus),
        });
      }).toList();

  // ─── Columnas ─────────────────────────────────────────────────────────────
  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
          title: 'Nombre',
          field: 'nombre',
          type: PlutoColumnType.text(),
          width: 210,
          renderer: (ctx) {
            final nombre = ctx.cell.value.toString();
            return Row(
              children: [
                avatarCircle(nombre: nombre, size: 50),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    nombre,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            );
          },
        ),
        PlutoColumn(
          title: 'Zona',
          field: 'zona',
          type: PlutoColumnType.text(),
          width: 130,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.map_outlined, size: 13, color: t.textSecondary),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  ctx.cell.value.toString(),
                  style: TextStyle(fontSize: 12, color: t.textSecondary),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Meta Mensual',
          field: 'meta',
          type: PlutoColumnType.number(),
          width: 145,
          renderer: (ctx) => Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                moneyFormat((ctx.cell.value as num).toDouble()),
                style: TextStyle(fontSize: 12, color: t.textSecondary),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Ventas Feb 2026',
          field: 'ventas',
          type: PlutoColumnType.number(),
          width: 155,
          renderer: (ctx) => Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                moneyFormat((ctx.cell.value as num).toDouble()),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: t.textPrimary,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: '% Cumpl.',
          field: 'pct',
          type: PlutoColumnType.number(),
          width: 105,
          renderer: (ctx) {
            final pct = (ctx.cell.value as num).toDouble();
            final color =
                pct >= 100 ? t.success : (pct >= 70 ? t.warning : t.error);
            return Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${pct.toStringAsFixed(0)} %',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: color,
                    fontSize: 12,
                  ),
                ),
              ),
            );
          },
        ),
        PlutoColumn(
          title: 'Comisión MXN',
          field: 'comision',
          type: PlutoColumnType.number(),
          width: 145,
          renderer: (ctx) => Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                moneyFormat((ctx.cell.value as num).toDouble()),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: t.indigo,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Estatus',
          field: 'estatus',
          type: PlutoColumnType.text(),
          width: 110,
          renderer: (ctx) => Align(
            alignment: Alignment.centerLeft,
            child: _estatusBadge(ctx.cell.value.toString(), t),
          ),
        ),
      ];

  Widget _estatusBadge(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'activo' => (t.success, t.successSoft, 'Activo'),
      'inactivo' => (t.neutral, t.border, 'Inactivo'),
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
          rowHeight: 70.0,
          columnHeight: 48.0,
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
