// lib/pages/notas_credito/notas_credito_page.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class NotasCreditoPage extends StatefulWidget {
  const NotasCreditoPage({super.key});
  @override
  State<NotasCreditoPage> createState() => _NotasCreditoPageState();
}

class _NotasCreditoPageState extends State<NotasCreditoPage> {
  late List<PlutoRow> _rows;

  @override
  void initState() {
    super.initState();
    _rows = MockData.notasCredito.map(_toRow).toList();
  }

  PlutoRow _toRow(NotaCredito nc) {
    final cliente = MockData.clienteById(nc.clienteId);
    return PlutoRow(cells: {
      'id': PlutoCell(value: nc.id),
      'factura': PlutoCell(value: nc.facturaId),
      'cliente': PlutoCell(value: cliente?.razonSocial ?? nc.clienteId),
      'fecha': PlutoCell(value: _fmt(nc.fecha)),
      'monto': PlutoCell(value: nc.monto),
      'motivo': PlutoCell(value: nc.motivo),
      'estatus': PlutoCell(value: nc.estatus),
      '_obj': PlutoCell(value: nc),
    });
  }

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
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Text('Notas de Crédito', style: AppTheme.h1(t)),
          ),
          const SizedBox(height: 6),
          // KPIs resumen
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _resumen(t),
          ),
          const SizedBox(height: 14),
          // Grid / Cards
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
    final lista = MockData.notasCredito;
    if (lista.isEmpty) {
      return Center(
          child: Text('Sin notas de crédito', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final nc = lista[i];
        final cliente = MockData.clienteById(nc.clienteId);
        final motivoLabel = switch (nc.motivo) {
          'devolucion' => 'Devolución',
          'descuento' => 'Descuento',
          'error_factura' => 'Error Factura',
          _ => nc.motivo,
        };
        return MobileInfoCard(
          t: t,
          title: nc.id,
          subtitle: cliente?.razonSocial ?? nc.clienteId,
          badge: _badge(nc.estatus, t),
          fields: [
            ('Factura', nc.facturaId),
            ('Fecha', _fmt(nc.fecha)),
            ('Monto MXN', moneyFormat(nc.monto)),
            ('Motivo', motivoLabel),
          ],
        );
      },
    );
  }

  // ─── Resumen ────────────────────────────────────────────────────────────────
  Widget _resumen(AppThemeData t) {
    final ncs = MockData.notasCredito;
    final total = ncs.fold(0.0, (s, n) => s + n.monto);
    final vigentes = ncs.where((n) => n.estatus == 'vigente').length;
    final aplicadas = ncs.where((n) => n.estatus == 'aplicada').length;

    return Row(
      children: [
        _kpiMini(t, 'Total Notas', moneyFormat(total), t.info,
            Icons.note_alt_outlined),
        const SizedBox(width: 10),
        _kpiMini(t, 'Vigentes', '$vigentes', t.warning, Icons.pending_outlined),
        const SizedBox(width: 10),
        _kpiMini(t, 'Aplicadas', '$aplicadas', t.success,
            Icons.check_circle_outline),
      ],
    );
  }

  Widget _kpiMini(AppThemeData t, String label, String value, Color color,
          IconData icon) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: AppTheme.cardDecoration(t),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: AppTheme.label(t)),
            const SizedBox(height: 2),
            Text(value,
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700, color: color)),
          ]),
        ]),
      );

  // ─── Columnas ─────────────────────────────────────────────────────────────
  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
            title: 'Folio NC',
            field: 'id',
            type: PlutoColumnType.text(),
            width: 130),
        PlutoColumn(
            title: 'Factura',
            field: 'factura',
            type: PlutoColumnType.text(),
            width: 130),
        PlutoColumn(
            title: 'Cliente',
            field: 'cliente',
            type: PlutoColumnType.text(),
            width: 210),
        PlutoColumn(
            title: 'Fecha',
            field: 'fecha',
            type: PlutoColumnType.text(),
            width: 105),
        PlutoColumn(
          title: 'Monto MXN',
          field: 'monto',
          type: PlutoColumnType.number(),
          width: 130,
          formatter: (v) => moneyFormat((v as num).toDouble()),
        ),
        PlutoColumn(
          title: 'Motivo',
          field: 'motivo',
          type: PlutoColumnType.text(),
          width: 160,
          renderer: (ctx) {
            final motivo = ctx.cell.value.toString();
            final label = switch (motivo) {
              'devolucion' => 'Devolución',
              'descuento' => 'Descuento',
              'error_factura' => 'Error en factura',
              'otro' => 'Otro',
              _ => motivo,
            };
            return Text(label, style: AppTheme.tableData(t));
          },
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
            hide: true),
      ];

  // ─── Badge ────────────────────────────────────────────────────────────────
  Widget _badge(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'vigente' => (t.warning, t.warningSoft, 'Vigente'),
      'aplicada' => (t.success, t.successSoft, 'Aplicada'),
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
