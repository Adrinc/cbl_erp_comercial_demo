// lib/pages/auditoria/auditoria_page.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:intl/intl.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class AuditoriaPage extends StatefulWidget {
  const AuditoriaPage({super.key});
  @override
  State<AuditoriaPage> createState() => _AuditoriaPageState();
}

class _AuditoriaPageState extends State<AuditoriaPage> {
  PlutoGridStateManager? _sm;

  // ── Filtros locales ───────────────────────────────────────────────────────────
  String _filtroModulo = 'todos';
  String _filtroAccion = 'todos';
  String _filtroUsuario = 'todos';

  final _dtFmt = DateFormat('dd/MM/yyyy HH:mm', 'es_MX');

  List<EventoAuditoria> get _filtrados {
    return MockData.auditoria.where((e) {
      if (_filtroModulo != 'todos' && e.modulo != _filtroModulo) return false;
      if (_filtroAccion != 'todos' && e.accion != _filtroAccion) return false;
      if (_filtroUsuario != 'todos' && e.usuario != _filtroUsuario)
        return false;
      return true;
    }).toList();
  }

  List<PlutoRow> get _rows => _filtrados
      .map((e) => PlutoRow(cells: {
            'ts': PlutoCell(value: _dtFmt.format(e.timestamp)),
            'usuario': PlutoCell(value: e.usuario),
            'modulo': PlutoCell(value: e.modulo),
            'accion': PlutoCell(value: e.accion),
            'desc': PlutoCell(value: e.descripcion),
            'ref': PlutoCell(value: e.referencia ?? '-'),
          }))
      .toList();

  // ── Colores de acción ─────────────────────────────────────────────────────────
  Color _accionColor(String accion, AppThemeData t) {
    switch (accion) {
      case 'crear':
        return t.success;
      case 'editar':
        return t.info;
      case 'eliminar':
        return t.error;
      case 'aprobar':
        return t.indigo;
      case 'cancelar':
        return t.warning;
      default:
        return t.neutral;
    }
  }

  Widget _accionBadge(String accion, AppThemeData t) {
    final c = _accionColor(accion, t);
    final icons = {
      'crear': Icons.add_circle_outline,
      'editar': Icons.edit_outlined,
      'eliminar': Icons.delete_outline,
      'aprobar': Icons.check_circle_outline,
      'cancelar': Icons.cancel_outlined,
    };
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icons[accion] ?? Icons.info_outline, size: 14, color: c),
      const SizedBox(width: 5),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: c.withOpacity(0.1),
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: c.withOpacity(0.35)),
        ),
        child: Text(accion.toUpperCase(),
            style: TextStyle(
                color: c,
                fontWeight: FontWeight.w700,
                fontSize: 10,
                letterSpacing: 0.4)),
      ),
    ]);
  }

  // ── Columnas ──────────────────────────────────────────────────────────────────
  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
          title: 'Fecha / Hora',
          field: 'ts',
          type: PlutoColumnType.text(),
          width: 145,
          renderer: (r) => Text(r.cell.value.toString(),
              style: TextStyle(
                  color: t.textSecondary, fontSize: 12, letterSpacing: 0.2)),
        ),
        PlutoColumn(
          title: 'Usuario',
          field: 'usuario',
          type: PlutoColumnType.text(),
          width: 170,
          renderer: (r) => Row(children: [
            CircleAvatar(
              radius: 13,
              backgroundColor: t.primary.withOpacity(0.12),
              child: Text(r.cell.value.toString().substring(0, 1).toUpperCase(),
                  style: TextStyle(
                      color: t.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: 7),
            Expanded(
                child: Text(r.cell.value.toString(),
                    style: TextStyle(color: t.textPrimary, fontSize: 12),
                    overflow: TextOverflow.ellipsis)),
          ]),
        ),
        PlutoColumn(
          title: 'Módulo',
          field: 'modulo',
          type: PlutoColumnType.text(),
          width: 140,
          renderer: (r) {
            final mod = r.cell.value.toString().replaceAll('_', ' ');
            return Text(mod[0].toUpperCase() + mod.substring(1),
                style: TextStyle(color: t.textPrimary, fontSize: 12));
          },
        ),
        PlutoColumn(
          title: 'Acción',
          field: 'accion',
          type: PlutoColumnType.text(),
          width: 130,
          renderer: (r) => _accionBadge(r.cell.value.toString(), t),
        ),
        PlutoColumn(
          title: 'Descripción',
          field: 'desc',
          type: PlutoColumnType.text(),
          width: 340,
          renderer: (r) => Tooltip(
            message: r.cell.value.toString(),
            child: Text(r.cell.value.toString(),
                style: TextStyle(color: t.textPrimary, fontSize: 12),
                overflow: TextOverflow.ellipsis),
          ),
        ),
        PlutoColumn(
          title: 'Referencia',
          field: 'ref',
          type: PlutoColumnType.text(),
          width: 150,
          renderer: (r) => Text(r.cell.value.toString(),
              style: TextStyle(
                  color:
                      r.cell.value.toString() != '-' ? t.info : t.textDisabled,
                  fontSize: 12,
                  fontWeight: r.cell.value.toString() != '-'
                      ? FontWeight.w600
                      : FontWeight.w400)),
        ),
      ];

  PlutoGridConfiguration _gridConfig(AppThemeData t) => PlutoGridConfiguration(
        style: PlutoGridStyleConfig(
          gridBackgroundColor: t.surface,
          rowColor: t.surface,
          oddRowColor:
              t.isDark ? const Color(0xFF1E3349) : const Color(0xFFF9FBFD),
          activatedColor: t.primary.withOpacity(0.07),
          borderColor: t.border,
          gridBorderColor: t.border,
          columnTextStyle: TextStyle(
              color: t.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 12),
          cellTextStyle: TextStyle(color: t.textPrimary, fontSize: 12),
        ),
        columnSize: const PlutoGridColumnSizeConfig(
            autoSizeMode: PlutoAutoSizeMode.scale),
      );

  // ── Listas de opciones para filtros ──────────────────────────────────────────
  List<String> get _modulos {
    final set = MockData.auditoria.map((e) => e.modulo).toSet().toList()
      ..sort();
    return ['todos', ...set];
  }

  List<String> get _acciones {
    final set = MockData.auditoria.map((e) => e.accion).toSet().toList()
      ..sort();
    return ['todos', ...set];
  }

  List<String> get _usuariosLista {
    final set = MockData.auditoria.map((e) => e.usuario).toSet().toList()
      ..sort();
    return ['todos', ...set];
  }

  String _moduloLabel(String m) {
    if (m == 'todos') return 'Todos los módulos';
    return m
        .replaceAll('_', ' ')
        .split(' ')
        .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }

  // ── Build ─────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    final data = _filtrados;

    // Conteo de acciones para chips
    final cuentas = <String, int>{};
    for (final e in MockData.auditoria)
      cuentas[e.accion] = (cuentas[e.accion] ?? 0) + 1;

    return ColoredBox(
      color: t.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ────────────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text('Auditoría del Sistema', style: AppTheme.h1(t)),
                        const SizedBox(height: 2),
                        Text(
                            '${data.length} eventos${data.length != MockData.auditoria.length ? ' (filtrados de ${MockData.auditoria.length})' : ''}',
                            style: AppTheme.label(t)
                                .copyWith(color: t.textSecondary)),
                        const SizedBox(height: 10),
                        Wrap(spacing: 6, runSpacing: 6, children: [
                          _accionKpiChip(
                              t, 'Crear', 'crear', cuentas['crear'] ?? 0),
                          _accionKpiChip(
                              t, 'Editar', 'editar', cuentas['editar'] ?? 0),
                          _accionKpiChip(t, 'Eliminar', 'eliminar',
                              cuentas['eliminar'] ?? 0),
                          _accionKpiChip(
                              t, 'Aprobar', 'aprobar', cuentas['aprobar'] ?? 0),
                          _accionKpiChip(t, 'Cancelar', 'cancelar',
                              cuentas['cancelar'] ?? 0),
                        ]),
                      ])
                : Row(children: [
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Text('Auditoría del Sistema', style: AppTheme.h1(t)),
                          const SizedBox(height: 2),
                          Text(
                              '${data.length} eventos${data.length != MockData.auditoria.length ? ' (filtrados de ${MockData.auditoria.length})' : ''}',
                              style: AppTheme.label(t)
                                  .copyWith(color: t.textSecondary)),
                        ])),
                    // KPI chips de acciones
                    Wrap(spacing: 8, children: [
                      _accionKpiChip(
                          t, 'Crear', 'crear', cuentas['crear'] ?? 0),
                      _accionKpiChip(
                          t, 'Editar', 'editar', cuentas['editar'] ?? 0),
                      _accionKpiChip(
                          t, 'Eliminar', 'eliminar', cuentas['eliminar'] ?? 0),
                      _accionKpiChip(
                          t, 'Aprobar', 'aprobar', cuentas['aprobar'] ?? 0),
                      _accionKpiChip(
                          t, 'Cancelar', 'cancelar', cuentas['cancelar'] ?? 0),
                    ]),
                  ]),
          ),
          const SizedBox(height: 14),

          // ── Filtros ────────────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: isMobile
                ? _filtroBotonMobile(context, t)
                : Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: t.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: t.border),
                    ),
                    child: Row(children: [
                      Icon(Icons.filter_list_outlined,
                          size: 17, color: t.textSecondary),
                      const SizedBox(width: 8),
                      Text('Filtrar:',
                          style: TextStyle(
                              color: t.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(width: 12),
                      Expanded(
                          child: _dropdown(
                              t,
                              'Módulo',
                              _filtroModulo,
                              _modulos,
                              _moduloLabel,
                              (v) => setState(() {
                                    _filtroModulo = v!;
                                    _sm?.resetCurrentState();
                                  }))),
                      const SizedBox(width: 10),
                      Expanded(
                          child: _dropdown(
                              t,
                              'Acción',
                              _filtroAccion,
                              _acciones,
                              _accionLabel,
                              (v) => setState(() {
                                    _filtroAccion = v!;
                                    _sm?.resetCurrentState();
                                  }))),
                      const SizedBox(width: 10),
                      Expanded(
                          child: _dropdown(
                              t,
                              'Usuario',
                              _filtroUsuario,
                              _usuariosLista,
                              (v) => v == 'todos' ? 'Todos' : v,
                              (v) => setState(() {
                                    _filtroUsuario = v!;
                                    _sm?.resetCurrentState();
                                  }))),
                      const SizedBox(width: 10),
                      if (_filtroModulo != 'todos' ||
                          _filtroAccion != 'todos' ||
                          _filtroUsuario != 'todos')
                        TextButton.icon(
                          onPressed: () => setState(() {
                            _filtroModulo = 'todos';
                            _filtroAccion = 'todos';
                            _filtroUsuario = 'todos';
                          }),
                          icon: const Icon(Icons.clear, size: 14),
                          label: const Text('Limpiar'),
                          style: TextButton.styleFrom(
                              foregroundColor: t.error,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 6)),
                        ),
                    ]),
                  ),
          ),
          const SizedBox(height: 12),

          // ── Grid / Cards ─────────────────────────────────────────────────────────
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
                            sm.setPageSize(25, notify: false);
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

  // ─── Botón filtros mobile (abre bottom sheet) ─────────────────────────────
  Widget _filtroBotonMobile(BuildContext context, AppThemeData t) {
    final activos = [_filtroModulo, _filtroAccion, _filtroUsuario]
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
                fontWeight:
                    activos > 0 ? FontWeight.w600 : FontWeight.w400),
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
            _filtroModulo = 'todos';
            _filtroAccion = 'todos';
            _filtroUsuario = 'todos';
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
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setModal) {
          void aplicar<T>(String campo, String valor) {
            setState(() {
              if (campo == 'modulo') _filtroModulo = valor;
              if (campo == 'accion') _filtroAccion = valor;
              if (campo == 'usuario') _filtroUsuario = valor;
            });
            setModal(() {});
          }

          return Container(
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: EdgeInsets.fromLTRB(
                24,
                16,
                24,
                24 + MediaQuery.of(ctx).viewInsets.bottom),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Barra de arrastre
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
                  if (_filtroModulo != 'todos' ||
                      _filtroAccion != 'todos' ||
                      _filtroUsuario != 'todos')
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _filtroModulo = 'todos';
                          _filtroAccion = 'todos';
                          _filtroUsuario = 'todos';
                        });
                        setModal(() {});
                      },
                      icon: const Icon(Icons.clear, size: 14),
                      label: const Text('Limpiar todo'),
                      style:
                          TextButton.styleFrom(foregroundColor: t.error),
                    ),
                ]),
                const SizedBox(height: 20),
                Text('Módulo',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.textSecondary)),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: _dropdown(t, 'Módulo', _filtroModulo, _modulos,
                      _moduloLabel, (v) => aplicar('modulo', v!)),
                ),
                const SizedBox(height: 16),
                Text('Acción',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.textSecondary)),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: _dropdown(t, 'Acción', _filtroAccion, _acciones,
                      _accionLabel, (v) => aplicar('accion', v!)),
                ),
                const SizedBox(height: 16),
                Text('Usuario',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.textSecondary)),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: _dropdown(
                      t,
                      'Usuario',
                      _filtroUsuario,
                      _usuariosLista,
                      (v) => v == 'todos' ? 'Todos los usuarios' : v,
                      (v) => aplicar('usuario', v!)),
                ),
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
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ─── Mobile list ──────────────────────────────────────────────────────────
  Widget _buildMobileList(AppThemeData t) {
    final lista = _filtrados;
    if (lista.isEmpty) {
      return Center(
          child: Text('Sin eventos de auditoría', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: lista.length,
      itemBuilder: (_, i) {
        final e = lista[i];
        return MobileInfoCard(
          t: t,
          title: e.descripcion,
          subtitle: _dtFmt.format(e.timestamp),
          badge: _accionBadge(e.accion, t),
          fields: [
            ('Usuario', e.usuario),
            ('Módulo', e.modulo),
            ('Referencia', e.referencia ?? '—'),
          ],
        );
      },
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────────
  Widget _dropdown(AppThemeData t, String hint, String val, List<String> opts,
      String Function(String) toLabel, ValueChanged<String?> onChange) {
    return DropdownButtonFormField<String>(
      value: val,
      decoration: InputDecoration(
        isDense: true,
        labelText: hint,
        labelStyle: TextStyle(color: t.textSecondary, fontSize: 11),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: t.border)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: t.border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: t.primary, width: 1.5)),
        filled: true,
        fillColor: t.background,
      ),
      style: TextStyle(color: t.textPrimary, fontSize: 12),
      dropdownColor: t.surface,
      items: opts
          .map((o) => DropdownMenuItem(
              value: o,
              child: Text(toLabel(o), overflow: TextOverflow.ellipsis)))
          .toList(),
      onChanged: onChange,
    );
  }

  String _accionLabel(String a) {
    const map = {
      'todos': 'Todas las acciones',
      'crear': 'Crear',
      'editar': 'Editar',
      'eliminar': 'Eliminar',
      'aprobar': 'Aprobar',
      'cancelar': 'Cancelar',
    };
    return map[a] ?? a;
  }

  Widget _accionKpiChip(
      AppThemeData t, String label, String accion, int count) {
    final c = _accionColor(accion, t);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: c.withOpacity(0.08),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: c.withOpacity(0.25)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(label,
            style:
                TextStyle(color: c, fontSize: 11, fontWeight: FontWeight.w600)),
        const SizedBox(width: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
          decoration: BoxDecoration(
              color: c.withOpacity(0.2),
              borderRadius: BorderRadius.circular(4)),
          child: Text('$count',
              style: TextStyle(
                  color: c, fontSize: 10, fontWeight: FontWeight.w800)),
        ),
      ]),
    );
  }
}
