// lib/pages/inventario/inventario_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/providers/providers.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class InventarioPage extends StatefulWidget {
  const InventarioPage({super.key});
  @override
  State<InventarioPage> createState() => _InventarioPageState();
}

class _InventarioPageState extends State<InventarioPage> {
  PlutoGridStateManager? _sm;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InventarioProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    return Consumer<InventarioProvider>(
      builder: (context, prov, _) {
        // ── Fix: sync rows al state manager (PlutoGrid ignora updates post-init)
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          if (_sm != null && _sm!.rows.length != prov.rows.length) {
            _sm!.removeAllRows();
            _sm!.appendRows(List.from(prov.rows));
            _sm!.setPage(1);
          }
        });
        final isMobile = MediaQuery.sizeOf(context).width <= 768;
        return ColoredBox(
          color: t.background,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Text('Inventario', style: AppTheme.h1(t)),
              ),
              const SizedBox(height: 16),
              // ── KPIs ─────────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(children: [
                  _kpi(t, 'Total SKUs', '${prov.totalSKUs}', t.info,
                          Icons.inventory_2_outlined)
                      .animate()
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: 0.12, end: 0, duration: 300.ms),
                  const SizedBox(width: 12),
                  _kpi(
                          t,
                          'Valor Inventario (costo)',
                          moneyFormat(prov.valorInventario),
                          t.indigo,
                          Icons.account_balance_outlined)
                      .animate(delay: 80.ms)
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: 0.12, end: 0, duration: 300.ms),
                  const SizedBox(width: 12),
                  _kpi(
                          t,
                          'Productos Bajo Stock',
                          '${prov.productosBajoStock}',
                          prov.productosBajoStock > 0 ? t.error : t.success,
                          Icons.warning_amber_outlined)
                      .animate(delay: 160.ms)
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: 0.12, end: 0, duration: 300.ms),
                ]),
              ),
              const SizedBox(height: 14),
              // ── Filtros ───────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _filtroCategorias(context, t, prov),
                    const SizedBox(height: 8),
                    _filtroEstatus(context, t, prov),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // ── Grid ─────────────────────────────────────────────────────────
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
                                sm.setPageSize(15, notify: false);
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
  Widget _buildMobileList(AppThemeData t, InventarioProvider prov) {
    final lista = MockData.productos.where((p) {
      final catOk = prov.filtroCategoria == 'todos' ||
          p.categoria == prov.filtroCategoria;
      final estOk =
          prov.filtroEstatus == 'todos' || p.estatus == prov.filtroEstatus;
      return catOk && estOk;
    }).toList();
    if (lista.isEmpty) {
      return Center(child: Text('Sin productos', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final p = lista[i];
        final margen = p.precioLista > 0
            ? ((p.precioLista - p.costo) / p.precioLista * 100)
            : 0.0;
        return MobileInfoCard(
          t: t,
          title: '${p.clave} – ${p.descripcion}',
          subtitle: '${p.categoria}  •  ${p.unidad}',
          badge: _badge(p.estatus, t),
          fields: [
            ('Stock disp.', '${p.stockDisponible}'),
            ('Precio lista', moneyFormat(p.precioLista)),
            ('Costo', moneyFormat(p.costo)),
            ('Margen', '${margen.toStringAsFixed(1)} %'),
          ],
        );
      },
    );
  }

  // ── KPI card ──────────────────────────────────────────────────────────────
  Widget _kpi(AppThemeData t, String label, String value, Color color,
          IconData icon) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: AppTheme.cardDecoration(t),
          child: Row(children: [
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
                  Text(value,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: t.textPrimary)),
                ])),
          ]),
        ),
      );

  // ── Filtro categorías ─────────────────────────────────────────────────────
  Widget _filtroCategorias(
      BuildContext ctx, AppThemeData t, InventarioProvider prov) {
    final cats = ['todos', ...prov.categorias];
    return Row(children: [
      Text('Categoría: ', style: AppTheme.label(t)),
      const SizedBox(width: 8),
      Expanded(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: cats.map((c) {
              final active = prov.filtroCategoria == c;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(c == 'todos' ? 'Todos' : c),
                  selected: active,
                  onSelected: (_) =>
                      ctx.read<InventarioProvider>().setCategoria(c),
                  selectedColor: t.primary.withValues(alpha: 0.14),
                  backgroundColor: t.surface,
                  side: BorderSide(color: active ? t.primary : t.border),
                  labelStyle: TextStyle(
                    color: active ? t.primary : t.textSecondary,
                    fontSize: 11,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    ]);
  }

  // ── Filtro estatus ────────────────────────────────────────────────────────
  Widget _filtroEstatus(
      BuildContext ctx, AppThemeData t, InventarioProvider prov) {
    const opts = ['todos', 'activo', 'descontinuado', 'agotado'];
    const labels = {
      'todos': 'Todos',
      'activo': 'Activo',
      'descontinuado': 'Descontinuado',
      'agotado': 'Agotado'
    };
    return Row(children: [
      Text('Estatus: ', style: AppTheme.label(t)),
      const SizedBox(width: 8),
      ...opts.map((o) {
        final active = prov.filtroEstatus == o;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: FilterChip(
            label: Text(labels[o]!),
            selected: active,
            onSelected: (_) => ctx.read<InventarioProvider>().setEstatus(o),
            selectedColor: t.primary.withValues(alpha: 0.14),
            backgroundColor: t.surface,
            side: BorderSide(color: active ? t.primary : t.border),
            labelStyle: TextStyle(
              color: active ? t.primary : t.textSecondary,
              fontSize: 11,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        );
      }),
    ]);
  }

  // ── Columnas ──────────────────────────────────────────────────────────────
  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
            title: 'SKU',
            field: 'clave',
            type: PlutoColumnType.text(),
            width: 100),
        PlutoColumn(
            title: 'Descripción',
            field: 'descripcion',
            type: PlutoColumnType.text(),
            width: 280),
        PlutoColumn(
            title: 'Categoría',
            field: 'categoria',
            type: PlutoColumnType.text(),
            width: 130),
        PlutoColumn(
            title: 'Unidad',
            field: 'unidad',
            type: PlutoColumnType.text(),
            width: 70),
        PlutoColumn(
            title: 'Stock',
            field: 'stock',
            type: PlutoColumnType.number(),
            width: 80),
        PlutoColumn(
            title: 'Reservado',
            field: 'reservado',
            type: PlutoColumnType.number(),
            width: 90),
        PlutoColumn(
          title: 'Disponible',
          field: 'disponible',
          type: PlutoColumnType.number(),
          width: 90,
          renderer: (ctx) {
            final val = (ctx.cell.value as num).toInt();
            final color = val <= 20
                ? t.error
                : val <= 50
                    ? t.warning
                    : t.success;
            return Text('$val',
                style: TextStyle(
                    color: color, fontWeight: FontWeight.w600, fontSize: 13));
          },
        ),
        PlutoColumn(
          title: 'Precio Lista',
          field: 'precio',
          type: PlutoColumnType.number(),
          width: 120,
          formatter: (v) => moneyFormat((v as num).toDouble()),
        ),
        PlutoColumn(
          title: 'Costo',
          field: 'costo',
          type: PlutoColumnType.number(),
          width: 110,
          formatter: (v) => moneyFormat((v as num).toDouble()),
        ),
        PlutoColumn(
          title: 'Margen %',
          field: 'margen',
          type: PlutoColumnType.number(),
          width: 90,
          renderer: (ctx) {
            final pct = (ctx.cell.value as num).toDouble();
            final color = pct >= 30
                ? t.success
                : pct >= 15
                    ? t.warning
                    : t.error;
            return Text('${pct.toStringAsFixed(1)} %',
                style: TextStyle(
                    color: color, fontWeight: FontWeight.w600, fontSize: 13));
          },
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
            title: '',
            field: '_obj',
            type: PlutoColumnType.text(),
            width: 0,
            hide: true),
      ];

  Widget _badge(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'activo' => (t.success, t.successSoft, 'Activo'),
      'agotado' => (t.error, t.errorSoft, 'Agotado'),
      'descontinuado' => (t.neutral, t.border, 'Descontinuado'),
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
