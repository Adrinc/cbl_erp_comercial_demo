// lib/pages/cotizaciones/cotizaciones_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/providers/providers.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/functions/asset_helper.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class CotizacionesPage extends StatefulWidget {
  const CotizacionesPage({super.key});
  @override
  State<CotizacionesPage> createState() => _CotizacionesPageState();
}

class _CotizacionesPageState extends State<CotizacionesPage> {
  PlutoGridStateManager? _sm;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CotizacionProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    return Consumer<CotizacionProvider>(
      builder: (context, prov, _) {
        // ── Fix: sincronizar rows al state manager (PlutoGrid ignora updates post-init)
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          if (_sm != null && _sm!.rows.length != prov.rows.length) {
            _sm!.removeAllRows();
            _sm!.appendRows(List.from(prov.rows));
            _sm!.setPage(1);
          }
        });
        return ColoredBox(
          color: t.background,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Cotizaciones', style: AppTheme.h1(t)),
                          const SizedBox(height: 2),
                          Text(
                              '${prov.totalCotizaciones} documentos  •  ${prov.totalActivas} activas',
                              style: AppTheme.label(t)
                                  .copyWith(color: t.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // ── KPI cards ───────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    _kpi(t, 'Valor Total Cotizado', prov.valorTotal, t.info,
                            Icons.description_outlined)
                        .animate()
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                    const SizedBox(width: 12),
                    _kpi(t, 'Valor Aprobado', prov.valorAprobado, t.success,
                            Icons.check_circle_outline)
                        .animate(delay: 80.ms)
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.12, end: 0, duration: 300.ms),
                    const SizedBox(width: 12),
                    _kpiInt(t, 'Activas (Env./Apr.)', prov.totalActivas,
                            t.warning, Icons.pending_outlined)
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
  Widget _buildMobileList(AppThemeData t, CotizacionProvider prov) {
    final lista = prov.filtroEstatus == 'todos'
        ? MockData.cotizaciones
        : MockData.cotizaciones
            .where((c) => c.estatus == prov.filtroEstatus)
            .toList();
    if (lista.isEmpty) {
      return Center(child: Text('Sin cotizaciones', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final c = lista[i];
        final cliente = MockData.clienteById(c.clienteId);
        final vendedor = MockData.vendedorById(c.vendedorId);
        return MobileInfoCard(
          t: t,
          imageWidget: companyCircle(
              nombre: cliente?.razonSocial ?? c.clienteId, size: 32),
          title: c.id,
          subtitle: cliente?.razonSocial ?? c.clienteId,
          badge: _badge(c.estatus, t),
          fields: [
            ('Vendedor', vendedor?.nombre ?? c.vendedorId),
            ('Fecha', fechaDescriptiva(c.fecha)),
            ('Vigencia', fechaDescriptiva(c.fechaVigencia)),
            ('Total MXN', moneyFormat(c.total)),
            if (c.condicionesPago != null) ('Condiciones', c.condicionesPago!),
          ],
        );
      },
    );
  }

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
                  Text(label, style: AppTheme.label(t), softWrap: true),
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
  Widget _filtros(BuildContext ctx, AppThemeData t, CotizacionProvider prov) {
    const chips = [
      'todos',
      'borrador',
      'enviada',
      'aprobada',
      'rechazada',
      'vencida',
      'convertida'
    ];
    final labels = {
      'todos': 'Todos',
      'borrador': 'Borrador',
      'enviada': 'Enviada',
      'aprobada': 'Aprobada',
      'rechazada': 'Rechazada',
      'vencida': 'Vencida',
      'convertida': 'Convertida',
    };
    return Wrap(
      spacing: 8,
      children: chips.map((c) {
        final active = prov.filtroEstatus == c;
        return FilterChip(
          label: Text(labels[c]!),
          selected: active,
          onSelected: (_) => ctx.read<CotizacionProvider>().setFiltro(c),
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
          width: 155,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.description_outlined, size: 14, color: t.info),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  ctx.cell.value.toString(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: t.info,
                    letterSpacing: 0.3,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Cliente',
          field: 'cliente',
          type: PlutoColumnType.text(),
          width: 240,
          renderer: (ctx) {
            final nombre = ctx.cell.value.toString();
            return Row(
              children: [
                companyCircle(nombre: nombre, size: 60),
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
                    maxLines: 2,
                  ),
                ),
              ],
            );
          },
        ),
        PlutoColumn(
          title: 'Vendedor',
          field: 'vendedor',
          type: PlutoColumnType.text(),
          width: 190,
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
                      fontWeight: FontWeight.w500,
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
          title: 'Fecha',
          field: 'fecha',
          type: PlutoColumnType.text(),
          width: 178,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.calendar_today_outlined,
                  size: 13, color: t.textSecondary),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  ctx.cell.value.toString(),
                  style: TextStyle(fontSize: 11.5, color: t.textSecondary),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Vigencia',
          field: 'vigencia',
          type: PlutoColumnType.text(),
          width: 178,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.event_outlined, size: 13, color: t.warning),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  ctx.cell.value.toString(),
                  style: TextStyle(fontSize: 11.5, color: t.textSecondary),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Total MXN',
          field: 'total',
          type: PlutoColumnType.number(),
          width: 150,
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
          title: 'Estatus',
          field: 'estatus',
          type: PlutoColumnType.text(),
          width: 130,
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

  // ─── Badge ────────────────────────────────────────────────────────────────
  Widget _badge(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'borrador' => (t.neutral, t.border, 'Borrador'),
      'enviada' => (t.warning, t.warningSoft, 'Enviada'),
      'aprobada' => (t.info, t.infoSoft, 'Aprobada'),
      'rechazada' => (t.error, t.errorSoft, 'Rechazada'),
      'vencida' => (t.error, t.errorSoft, 'Vencida'),
      'convertida' => (t.success, t.successSoft, 'Convertida'),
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
