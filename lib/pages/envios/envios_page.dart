// lib/pages/envios/envios_page.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/asset_helper.dart';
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
          'fecha_envio': PlutoCell(value: fechaDescriptiva(e.fechaEnvio)),
          'fecha_entrega': PlutoCell(
              value: e.fechaEntrega != null
                  ? fechaDescriptiva(e.fechaEntrega!)
                  : '—'),
          'estatus': PlutoCell(value: e.estatus),
          '_obj': PlutoCell(value: e),
        });
      }).toList();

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
            child: isMobile
                ? _filtroBotonMobile(context, t)
                : Column(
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
          imageWidget: companyCircle(
              nombre: cliente?.razonSocial ?? e.clienteId, size: 32),
          title: e.id,
          subtitle: cliente?.razonSocial ?? e.clienteId,
          badge: _badge(e.estatus, t),
          fields: [
            ('OV', e.ordenVentaId),
            ('Transportista', e.transportista),
            ('Guía', e.guia),
            ('Fecha Envío', fechaDescriptiva(e.fechaEnvio)),
            (
              'Entrega',
              e.fechaEntrega != null ? fechaDescriptiva(e.fechaEntrega!) : '—'
            ),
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
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _kpiChip(t, '$total', 'Total envíos', t.info),
        _kpiChip(t, '$entregados', 'Entregados', t.success),
        _kpiChip(t, '$enRuta', 'En ruta', t.info),
        _kpiChip(t, '$incidencia', 'Con incidencia',
            incidencia > 0 ? t.error : t.neutral),
      ],
    );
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

  // ─── Botón filtros mobile ─────────────────────────────────────────────────
  Widget _filtroBotonMobile(BuildContext context, AppThemeData t) {
    final activos = [_filtroTransportista, _filtroEstatus]
        .where((f) => f != 'todos')
        .length;
    return Row(children: [
      Expanded(
        child: OutlinedButton.icon(
          icon: Badge(
            isLabelVisible: activos > 0,
            label: Text('$activos',
                style: const TextStyle(fontSize: 10, color: Colors.white)),
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: Icon(Icons.tune_outlined,
                size: 18, color: activos > 0 ? t.primary : t.textSecondary),
          ),
          label: Text(
            activos > 0 ? 'Filtros activos ($activos)' : 'Filtros',
            style: TextStyle(
                color: activos > 0 ? t.primary : t.textSecondary,
                fontWeight: activos > 0 ? FontWeight.w600 : FontWeight.w400),
          ),
          style: OutlinedButton.styleFrom(
            side: BorderSide(
                color: activos > 0 ? t.primary : t.border, width: 1.2),
            backgroundColor:
                activos > 0 ? t.primary.withValues(alpha: 0.06) : t.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () => _abrirFiltrosSheet(context, t),
        ),
      ),
      if (activos > 0) ...[
        const SizedBox(width: 8),
        IconButton(
          onPressed: () => setState(() {
            _filtroTransportista = 'todos';
            _filtroEstatus = 'todos';
          }),
          icon: Icon(Icons.clear, color: t.error, size: 18),
          tooltip: 'Limpiar filtros',
          style: IconButton.styleFrom(
            backgroundColor: t.errorSoft,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    ]);
  }

  void _abrirFiltrosSheet(BuildContext context, AppThemeData t) {
    final transLabels = {
      'todos': 'Todos',
      'propio': 'Propio',
      'fedex': 'FedEx',
      'estafeta': 'Estafeta',
      'dhl': 'DHL',
    };
    final estLabels = {
      'todos': 'Todos',
      'preparando': 'Preparando',
      'en_ruta': 'En ruta',
      'entregado': 'Entregado',
      'incidencia': 'Incidencia',
    };

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setModal) {
          Widget chipGroup(Map<String, String> labels, String seleccionado,
              void Function(String) onSelect) {
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: labels.entries.map((e) {
                final active = seleccionado == e.key;
                return FilterChip(
                  label: Text(e.value),
                  selected: active,
                  onSelected: (_) {
                    setState(() => onSelect(e.key));
                    setModal(() {});
                  },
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

          return Container(
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: EdgeInsets.fromLTRB(
                24, 16, 24, 24 + MediaQuery.of(ctx).viewInsets.bottom),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                        color: t.border,
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                const SizedBox(height: 20),
                Row(children: [
                  Text('Filtros', style: AppTheme.h2(t)),
                  const Spacer(),
                  if (_filtroTransportista != 'todos' ||
                      _filtroEstatus != 'todos')
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _filtroTransportista = 'todos';
                          _filtroEstatus = 'todos';
                        });
                        setModal(() {});
                      },
                      icon: const Icon(Icons.clear, size: 14),
                      label: const Text('Limpiar todo'),
                      style: TextButton.styleFrom(foregroundColor: t.error),
                    ),
                ]),
                const SizedBox(height: 20),
                Text('Transportista',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.textSecondary)),
                const SizedBox(height: 10),
                chipGroup(transLabels, _filtroTransportista,
                    (v) => _filtroTransportista = v),
                const SizedBox(height: 20),
                Text('Estatus',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.textSecondary)),
                const SizedBox(height: 10),
                chipGroup(estLabels, _filtroEstatus, (v) => _filtroEstatus = v),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: FilledButton.styleFrom(
                      backgroundColor: t.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Aplicar',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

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
          width: 145,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.local_shipping_outlined, size: 14, color: t.indigo),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  ctx.cell.value.toString(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: t.indigo,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Folio OV',
          field: 'ov',
          type: PlutoColumnType.text(),
          width: 135,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.receipt_long_outlined, size: 13, color: t.info),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  ctx.cell.value.toString(),
                  style: TextStyle(
                      fontSize: 12, color: t.info, fontWeight: FontWeight.w500),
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
          width: 230,
          renderer: (ctx) {
            final nombre = ctx.cell.value.toString();
            return Row(
              children: [
                companyCircle(nombre: nombre, size: 50),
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
          title: 'Transportista',
          field: 'transportista',
          type: PlutoColumnType.text(),
          width: 130,
          renderer: (ctx) {
            final v = ctx.cell.value.toString();
            final (String label, IconData icon, Color color) = switch (v) {
              'propio' => ('Propio', Icons.directions_car_outlined, t.success),
              'fedex' => ('FedEx', Icons.flight_outlined, t.info),
              'estafeta' => (
                  'Estafeta',
                  Icons.delivery_dining_outlined,
                  t.warning
                ),
              'dhl' => ('DHL', Icons.flight_outlined, t.error),
              _ => (v, Icons.local_shipping_outlined, t.neutral),
            };
            return Row(children: [
              Icon(icon, size: 13, color: color),
              const SizedBox(width: 5),
              Expanded(
                child: Text(label,
                    style: TextStyle(
                        fontSize: 12,
                        color: color,
                        fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis),
              ),
            ]);
          },
        ),
        PlutoColumn(
          title: 'Guía',
          field: 'guia',
          type: PlutoColumnType.text(),
          width: 175,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.tag, size: 12, color: t.textSecondary),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  ctx.cell.value.toString(),
                  style: TextStyle(
                    fontSize: 11,
                    color: t.textSecondary,
                    fontFamily: 'monospace',
                    letterSpacing: 0.3,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Fecha Envío',
          field: 'fecha_envio',
          type: PlutoColumnType.text(),
          width: 185,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.upload_outlined, size: 13, color: t.textSecondary),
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
          title: 'Fecha Entrega',
          field: 'fecha_entrega',
          type: PlutoColumnType.text(),
          width: 195,
          renderer: (ctx) {
            final val = ctx.cell.value.toString();
            final isDash = val == '—';
            return Row(
              children: [
                Icon(
                  isDash
                      ? Icons.hourglass_empty_outlined
                      : Icons.check_circle_outline,
                  size: 13,
                  color: isDash ? t.neutral : t.success,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    val,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: isDash ? t.neutral : t.success,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            );
          },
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
