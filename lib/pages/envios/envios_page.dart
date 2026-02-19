// lib/pages/envios/envios_page.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class EnviosPage extends StatefulWidget {
  const EnviosPage({super.key});
  @override
  State<EnviosPage> createState() => _EnviosPageState();
}

class _EnviosPageState extends State<EnviosPage> {
  String _filtroTransportista = 'todos';
  String _filtroEstatus = 'todos';
  late List<Envio> _todos;

  @override
  void initState() {
    super.initState();
    _todos = List.from(MockData.envios);
  }

  List<Envio> get _filtrados => _todos.where((e) {
        final tOk = _filtroTransportista == 'todos' ||
            e.transportista == _filtroTransportista;
        final sOk = _filtroEstatus == 'todos' || e.estatus == _filtroEstatus;
        return tOk && sOk;
      }).toList();

  List<PlutoRow> get _rows => _filtrados.map((e) {
        final cliente = MockData.clienteById(e.clienteId);
        return PlutoRow(cells: {
          'id': PlutoCell(value: e.id),
          'ov': PlutoCell(value: e.ordenVentaId),
          'cliente': PlutoCell(value: cliente?.razonSocial ?? e.clienteId),
          'transportista': PlutoCell(value: e.transportista),
          'guia': PlutoCell(value: e.guia),
          'fecha_envio': PlutoCell(value: _fmt(e.fechaEnvio)),
          'fecha_entrega': PlutoCell(
              value: e.fechaEntrega != null ? _fmt(e.fechaEntrega!) : '—'),
          'estatus': PlutoCell(value: e.estatus),
          '_obj': PlutoCell(value: e),
        });
      }).toList();

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    return ColoredBox(
      color: t.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Text('Envíos / Logística', style: AppTheme.h1(t)),
          ),
          const SizedBox(height: 16),
          // ── KPIs compactos ──────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _kpis(t),
          ),
          const SizedBox(height: 14),
          // ── Filtros ─────────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _filtroRow(
                    t,
                    'Transportista',
                    ['todos', 'propio', 'fedex', 'estafeta', 'dhl'],
                    _filtroTransportista,
                    (v) => setState(() => _filtroTransportista = v)),
                const SizedBox(height: 8),
                _filtroRow(
                    t,
                    'Estatus',
                    [
                      'todos',
                      'preparando',
                      'en_ruta',
                      'entregado',
                      'incidencia'
                    ],
                    _filtroEstatus,
                    (v) => setState(() => _filtroEstatus = v)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // ── Grid ─────────────────────────────────────────────────────────────
          Expanded(
            child: isMobile
                ? _buildMobileList(t)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                    child: Container(
                      decoration: AppTheme.tableDecoration(t),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: PlutoGrid(
                          columns: _columns(t),
                          rows: _rows,
                          onLoaded: (e) =>
                              e.stateManager.setShowColumnFilter(false),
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
  }

  // ─── Mobile list ──────────────────────────────────────────────────────────
  Widget _buildMobileList(AppThemeData t) {
    final lista = _filtrados;
    if (lista.isEmpty) {
      return Center(child: Text('Sin envíos', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final e = lista[i];
        final cliente = MockData.clienteById(e.clienteId);
        return MobileInfoCard(
          t: t,
          title: e.id,
          subtitle: cliente?.razonSocial ?? e.clienteId,
          badge: _badge(e.estatus, t),
          fields: [
            ('OV', e.ordenVentaId),
            ('Transportista', e.transportista),
            ('Guía', e.guia),
            ('Fecha Envío', _fmt(e.fechaEnvio)),
            ('Entrega', e.fechaEntrega != null ? _fmt(e.fechaEntrega!) : '—'),
          ],
        );
      },
    );
  }

  // ── KPIs ────────────────────────────────────────────────────────────────────
  Widget _kpis(AppThemeData t) {
    final total = _todos.length;
    final entregados = _todos.where((e) => e.estatus == 'entregado').length;
    final enRuta = _todos.where((e) => e.estatus == 'en_ruta').length;
    final incidencia = _todos.where((e) => e.estatus == 'incidencia').length;
    return Row(children: [
      _kpiChip(t, '$total', 'Total envíos', t.info),
      const SizedBox(width: 10),
      _kpiChip(t, '$entregados', 'Entregados', t.success),
      const SizedBox(width: 10),
      _kpiChip(t, '$enRuta', 'En ruta', t.info),
      const SizedBox(width: 10),
      _kpiChip(t, '$incidencia', 'Con incidencia',
          incidencia > 0 ? t.error : t.neutral),
    ]);
  }

  Widget _kpiChip(AppThemeData t, String val, String label, Color color) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: AppTheme.cardDecoration(t),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12), shape: BoxShape.circle),
            child: Center(
                child: Text(val,
                    style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w700,
                        fontSize: 14))),
          ),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: t.textSecondary, fontSize: 12)),
        ]),
      );

  // ── Filtro genérico ───────────────────────────────────────────────────────
  Widget _filtroRow(AppThemeData t, String titulo, List<String> opts,
      String seleccionado, ValueChanged<String> onChange) {
    final labels = {
      'todos': 'Todos',
      'propio': 'Propio',
      'fedex': 'FedEx',
      'estafeta': 'Estafeta',
      'dhl': 'DHL',
      'preparando': 'Preparando',
      'en_ruta': 'En ruta',
      'entregado': 'Entregado',
      'incidencia': 'Incidencia',
    };
    return Row(children: [
      Text('$titulo: ', style: AppTheme.label(t)),
      const SizedBox(width: 8),
      ...opts.map((o) {
        final active = seleccionado == o;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: FilterChip(
            label: Text(labels[o] ?? o),
            selected: active,
            onSelected: (_) => onChange(o),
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
            title: 'Folio ENV',
            field: 'id',
            type: PlutoColumnType.text(),
            width: 135),
        PlutoColumn(
            title: 'Folio OV',
            field: 'ov',
            type: PlutoColumnType.text(),
            width: 130),
        PlutoColumn(
            title: 'Cliente',
            field: 'cliente',
            type: PlutoColumnType.text(),
            width: 210),
        PlutoColumn(
          title: 'Transportista',
          field: 'transportista',
          type: PlutoColumnType.text(),
          width: 120,
          renderer: (ctx) {
            final v = ctx.cell.value.toString();
            final label = {
                  'propio': 'Propio',
                  'fedex': 'FedEx',
                  'estafeta': 'Estafeta',
                  'dhl': 'DHL'
                }[v] ??
                v;
            return Text(label, style: AppTheme.tableData(t));
          },
        ),
        PlutoColumn(
            title: 'Guía',
            field: 'guia',
            type: PlutoColumnType.text(),
            width: 170),
        PlutoColumn(
            title: 'Fecha Envío',
            field: 'fecha_envio',
            type: PlutoColumnType.text(),
            width: 105),
        PlutoColumn(
            title: 'Fecha Entrega',
            field: 'fecha_entrega',
            type: PlutoColumnType.text(),
            width: 115),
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
      'preparando' => (t.warning, t.warningSoft, 'Preparando'),
      'en_ruta' => (t.info, t.infoSoft, 'En ruta'),
      'entregado' => (t.success, t.successSoft, 'Entregado'),
      'incidencia' => (t.error, t.errorSoft, 'Incidencia'),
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
