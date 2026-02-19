// lib/pages/pagos/pagos_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/providers/providers.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class PagosPage extends StatefulWidget {
  const PagosPage({super.key});
  @override
  State<PagosPage> createState() => _PagosPageState();
}

class _PagosPageState extends State<PagosPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PagoProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    return Consumer<PagoProvider>(
      builder: (context, prov, _) {
        final isMobile = MediaQuery.sizeOf(context).width <= 768;
        return ColoredBox(
          color: t.background,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Text('Pagos Aplicados', style: AppTheme.h1(t)),
              ),
              // KPI + filtros en una fila
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // KPI card
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: AppTheme.cardDecoration(t),
                      child: Row(children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: t.success.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.payments_outlined,
                              color: t.success, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Total cobrado (${prov.countPeriodo} pagos)',
                                  style: AppTheme.label(t)),
                              const SizedBox(height: 3),
                              Text(moneyFormat(prov.totalPeriodo),
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: t.success)),
                            ]),
                      ]),
                    ),
                    const SizedBox(width: 16),
                    // Filtros forma de pago
                    Expanded(child: _filtros(context, t, prov)),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Grid / Cards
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
      },
    );
  }

  // ─── Mobile list ──────────────────────────────────────────────────────────
  Widget _buildMobileList(AppThemeData t, PagoProvider prov) {
    final lista = prov.filtroForma == 'todos'
        ? MockData.pagos
        : MockData.pagos.where((p) => p.formaPago == prov.filtroForma).toList();
    if (lista.isEmpty) {
      return Center(child: Text('Sin pagos', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final p = lista[i];
        final cliente = MockData.clienteById(p.clienteId);
        return MobileInfoCard(
          t: t,
          title: p.id,
          subtitle: cliente?.razonSocial ?? p.clienteId,
          fields: [
            ('Factura', p.facturaId),
            ('Fecha', _fmtDate(p.fecha)),
            ('Forma de Pago', p.formaPago),
            ('Referencia', p.referencia),
            ('Monto MXN', moneyFormat(p.monto)),
          ],
        );
      },
    );
  }

  String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  Widget _filtros(BuildContext ctx, AppThemeData t, PagoProvider prov) {
    final formas = ['todos', 'transferencia', 'cheque', 'efectivo', 'tarjeta'];
    final labels = {
      'todos': 'Todos',
      'transferencia': 'Transferencia',
      'cheque': 'Cheque',
      'efectivo': 'Efectivo',
      'tarjeta': 'Tarjeta',
    };
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: formas.map((f) {
        final active = prov.filtroForma == f;
        return FilterChip(
          label: Text(labels[f]!),
          selected: active,
          onSelected: (_) => ctx.read<PagoProvider>().setFiltro(f),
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

  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
            title: 'Folio PAG',
            field: 'id',
            type: PlutoColumnType.text(),
            width: 130),
        PlutoColumn(
            title: 'Cliente',
            field: 'cliente',
            type: PlutoColumnType.text(),
            width: 210),
        PlutoColumn(
            title: 'Factura',
            field: 'factura',
            type: PlutoColumnType.text(),
            width: 130),
        PlutoColumn(
            title: 'Fecha',
            field: 'fecha',
            type: PlutoColumnType.text(),
            width: 105),
        PlutoColumn(
          title: 'Monto MXN',
          field: 'monto',
          type: PlutoColumnType.number(),
          width: 140,
          formatter: (v) => moneyFormat((v as num).toDouble()),
        ),
        PlutoColumn(
          title: 'Forma de Pago',
          field: 'forma_pago',
          type: PlutoColumnType.text(),
          width: 130,
          renderer: (ctx) {
            final forma = ctx.cell.value.toString();
            final (Color color, IconData icon) = switch (forma) {
              'transferencia' => (t.info, Icons.swap_horiz),
              'cheque' => (t.indigo, Icons.article_outlined),
              'efectivo' => (t.success, Icons.payments_outlined),
              'tarjeta' => (t.warning, Icons.credit_card_outlined),
              _ => (t.neutral, Icons.help_outline),
            };
            return Row(children: [
              Icon(icon, color: color, size: 14),
              const SizedBox(width: 6),
              Text(forma[0].toUpperCase() + forma.substring(1),
                  style: TextStyle(
                      color: color, fontSize: 12, fontWeight: FontWeight.w500)),
            ]);
          },
        ),
        PlutoColumn(
            title: 'Referencia',
            field: 'referencia',
            type: PlutoColumnType.text(),
            width: 140),
        PlutoColumn(
            title: '',
            field: '_obj',
            type: PlutoColumnType.text(),
            width: 0,
            hide: true),
      ];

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
