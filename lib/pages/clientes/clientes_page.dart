// lib/pages/clientes/clientes_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/functions/asset_helper.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class ClientesPage extends StatefulWidget {
  const ClientesPage({super.key});
  @override
  State<ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<ClientesPage> {
  PlutoGridStateManager? _sm;

  String _filtroSegmento = 'todos';
  String _filtroEstatus = 'todos';

  List<Cliente> get _filtrados {
    var lista = MockData.clientes;
    if (_filtroSegmento != 'todos')
      lista = lista.where((c) => c.segmento == _filtroSegmento).toList();
    if (_filtroEstatus != 'todos')
      lista = lista.where((c) => c.estatus == _filtroEstatus).toList();
    return lista;
  }

  List<PlutoRow> get _rows => _filtrados.map((c) {
        final vendedor = MockData.vendedorById(c.vendedorId ?? '');
        return PlutoRow(cells: {
          'razon': PlutoCell(value: c.razonSocial),
          'rfc': PlutoCell(value: c.rfc),
          'contacto': PlutoCell(value: c.contactoPrincipal),
          'ciudad': PlutoCell(value: '${c.ciudad}, ${c.estado}'),
          'vendedor': PlutoCell(value: vendedor?.nombre ?? '—'),
          'segmento': PlutoCell(value: c.segmento),
          'limite': PlutoCell(value: c.limiteCredito),
          'dias': PlutoCell(value: c.diasCredito),
          'estatus': PlutoCell(value: c.estatus),
          '_obj': PlutoCell(value: c),
        });
      }).toList();

  // ─── KPIs ─────────────────────────────────────────────────────────────────
  int get _totalClientes => MockData.clientes.length;
  int get _segA => MockData.clientes.where((c) => c.segmento == 'A').length;
  int get _segB => MockData.clientes.where((c) => c.segmento == 'B').length;
  int get _segC => MockData.clientes.where((c) => c.segmento == 'C').length;
  int get _activos =>
      MockData.clientes.where((c) => c.estatus == 'activo').length;

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    return ColoredBox(
      color: t.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ────────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Clientes', style: AppTheme.h1(t)),
                const SizedBox(height: 2),
                Text(
                    '$_totalClientes clientes empresariales  •  $_activos activos',
                    style: AppTheme.label(t).copyWith(color: t.textSecondary)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // ── KPI chips de segmento ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                _segChip(t, 'Total', '$_totalClientes', t.info)
                    .animate()
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.12, end: 0, duration: 300.ms),
                _segChip(t, 'Seg. A', '$_segA', t.success)
                    .animate(delay: 60.ms)
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.12, end: 0, duration: 300.ms),
                _segChip(t, 'Seg. B', '$_segB', t.warning)
                    .animate(delay: 120.ms)
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.12, end: 0, duration: 300.ms),
                _segChip(t, 'Seg. C', '$_segC', t.neutral)
                    .animate(delay: 180.ms)
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.12, end: 0, duration: 300.ms),
                _segChip(t, 'Activos', '$_activos', t.success)
                    .animate(delay: 240.ms)
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.12, end: 0, duration: 300.ms),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // ── Filtros ───────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                _dropdown(
                  t,
                  'Segmento',
                  {
                    'todos': 'Todos',
                    'A': 'Segmento A',
                    'B': 'Segmento B',
                    'C': 'Segmento C'
                  },
                  _filtroSegmento,
                  (v) => setState(() {
                    _filtroSegmento = v!;
                    _rebuildGrid();
                  }),
                ),
                const SizedBox(width: 12),
                _dropdown(
                  t,
                  'Estatus',
                  {
                    'todos': 'Todos',
                    'activo': 'Activo',
                    'inactivo': 'Inactivo',
                    'suspendido': 'Suspendido'
                  },
                  _filtroEstatus,
                  (v) => setState(() {
                    _filtroEstatus = v!;
                    _rebuildGrid();
                  }),
                ),
                const Spacer(),
                if (_filtroSegmento != 'todos' || _filtroEstatus != 'todos')
                  TextButton.icon(
                    onPressed: () => setState(() {
                      _filtroSegmento = 'todos';
                      _filtroEstatus = 'todos';
                      _rebuildGrid();
                    }),
                    icon: const Icon(Icons.clear, size: 14),
                    label: const Text('Limpiar'),
                    style:
                        TextButton.styleFrom(foregroundColor: t.textSecondary),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // ── Grid / Cards ─────────────────────────────────────────────────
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
  }

  // ─── Mobile list ──────────────────────────────────────────────────────────
  Widget _buildMobileList(AppThemeData t) {
    final lista = _filtrados;
    if (lista.isEmpty) {
      return Center(child: Text('Sin clientes', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final c = lista[i];
        final vendedor = MockData.vendedorById(c.vendedorId ?? '');
        return MobileInfoCard(
          t: t,
          imageWidget: companyCircle(nombre: c.razonSocial, size: 32),
          title: c.razonSocial,
          subtitle: '${c.ciudad}, ${c.estado}',
          badge: _segBadge(c.segmento, t),
          badge2: _estatusBadge(c.estatus, t),
          fields: [
            ('RFC', c.rfc),
            ('Contacto', c.contactoPrincipal),
            ('Vendedor', vendedor?.nombre ?? '—'),
            ('Límite Créd.', moneyFormat(c.limiteCredito)),
            ('Días Créd.', '${c.diasCredito} d'),
          ],
        );
      },
    );
  }

  void _rebuildGrid() {
    if (_sm != null) {
      _sm!.removeAllRows();
      _sm!.appendRows(_rows);
    }
  }

  // ─── Seg chip ─────────────────────────────────────────────────────────────
  Widget _segChip(AppThemeData t, String label, String count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: t.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 12, color: t.textSecondary)),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10)),
            child: Text(count,
                style: TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700, color: color)),
          ),
        ],
      ),
    );
  }

  // ─── Dropdown filtro ──────────────────────────────────────────────────────
  Widget _dropdown(AppThemeData t, String hint, Map<String, String> opts,
      String value, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: t.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(hint,
              style: TextStyle(fontSize: 13, color: t.textSecondary)),
          style: TextStyle(fontSize: 13, color: t.textPrimary),
          dropdownColor: t.surface,
          borderRadius: BorderRadius.circular(8),
          items: opts.entries
              .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ─── Columnas ─────────────────────────────────────────────────────────────
  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
          title: 'Razón Social',
          field: 'razon',
          type: PlutoColumnType.text(),
          width: 270,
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
          title: 'RFC',
          field: 'rfc',
          type: PlutoColumnType.text(),
          width: 130,
          renderer: (ctx) => Text(
            ctx.cell.value.toString(),
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: t.textSecondary,
              fontFamily: 'monospace',
              letterSpacing: 0.8,
            ),
          ),
        ),
        PlutoColumn(
          title: 'Contacto',
          field: 'contacto',
          type: PlutoColumnType.text(),
          width: 195,
          renderer: (ctx) {
            final nombre = ctx.cell.value.toString();
            return Row(
              children: [
                avatarCircle(nombre: nombre, size: 45),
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
          title: 'Ciudad / Estado',
          field: 'ciudad',
          type: PlutoColumnType.text(),
          width: 185,
          renderer: (ctx) => Row(
            children: [
              Icon(Icons.location_on_outlined,
                  size: 13, color: t.textSecondary),
              const SizedBox(width: 4),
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
          title: 'Vendedor',
          field: 'vendedor',
          type: PlutoColumnType.text(),
          width: 175,
          renderer: (ctx) {
            final nombre = ctx.cell.value.toString();
            if (nombre == '—') {
              return Row(
                children: [
                  Icon(Icons.person_off_outlined, size: 14, color: t.neutral),
                  const SizedBox(width: 6),
                  Text('—', style: TextStyle(color: t.neutral, fontSize: 12)),
                ],
              );
            }
            return Row(
              children: [
                avatarCircle(nombre: nombre, size: 45),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    nombre,
                    style: TextStyle(
                      fontSize: 11.5,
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
          title: 'Seg.',
          field: 'segmento',
          type: PlutoColumnType.text(),
          width: 70,
          renderer: (ctx) =>
              Center(child: _segBadge(ctx.cell.value.toString(), t)),
        ),
        PlutoColumn(
          title: 'Límite Crédito',
          field: 'limite',
          type: PlutoColumnType.number(),
          width: 145,
          renderer: (ctx) => Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                moneyFormat((ctx.cell.value as num).toDouble()),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: t.textPrimary,
                ),
              ),
            ],
          ),
        ),
        PlutoColumn(
          title: 'Días Cred.',
          field: 'dias',
          type: PlutoColumnType.number(),
          width: 90,
          renderer: (ctx) => Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: t.infoSoft,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${(ctx.cell.value as num).toInt()} d',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: t.info,
                ),
              ),
            ),
          ),
        ),
        PlutoColumn(
          title: 'Estatus',
          field: 'estatus',
          type: PlutoColumnType.text(),
          width: 115,
          renderer: (ctx) => Align(
            alignment: Alignment.centerLeft,
            child: _estatusBadge(ctx.cell.value.toString(), t),
          ),
        ),
        PlutoColumn(
            title: '',
            field: '_obj',
            type: PlutoColumnType.text(),
            width: 0,
            hide: true),
      ];

  // ─── Segmento badge ───────────────────────────────────────────────────────
  Widget _segBadge(String seg, AppThemeData t) {
    final color = switch (seg) {
      'A' => t.success,
      'B' => t.warning,
      'C' => t.neutral,
      _ => t.neutral,
    };
    return Container(
      width: 28,
      height: 22,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Center(
          child: Text(seg,
              style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w700, color: color))),
    );
  }

  // ─── Estatus badge ────────────────────────────────────────────────────────
  Widget _estatusBadge(String estatus, AppThemeData t) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'activo' => (t.success, t.successSoft, 'Activo'),
      'inactivo' => (t.neutral, t.border, 'Inactivo'),
      'suspendido' => (t.error, t.errorSoft, 'Suspendido'),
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
