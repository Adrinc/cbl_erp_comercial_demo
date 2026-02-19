// lib/pages/usuarios/usuarios_page.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/functions/date_time_format.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class UsuariosPage extends StatefulWidget {
  const UsuariosPage({super.key});
  @override
  State<UsuariosPage> createState() => _UsuariosPageState();
}

class _UsuariosPageState extends State<UsuariosPage> {
  PlutoGridStateManager? _sm;

  // Copia local editable
  late List<UsuarioSistema> _usuarios;
  late List<PlutoRow> _rows;

  @override
  void initState() {
    super.initState();
    _usuarios = List.from(MockData.usuarios);
    _rows = _buildRows(_usuarios);
  }

  List<PlutoRow> _buildRows(List<UsuarioSistema> list) => list
      .map((u) => PlutoRow(cells: {
            'nombre': PlutoCell(value: u.nombre),
            'email': PlutoCell(value: u.email),
            'rol': PlutoCell(value: u.rol),
            'acceso': PlutoCell(value: dateTimeFormat(u.ultimoAcceso)),
            'estatus': PlutoCell(value: u.estatus),
            '_obj': PlutoCell(value: u),
          }))
      .toList();

  // ── Colores de rol ────────────────────────────────────────────────────────────
  Color _rolColor(String rol, AppThemeData t) {
    switch (rol) {
      case 'admin':
        return t.error;
      case 'gerente':
        return t.indigo;
      case 'vendedor':
        return t.info;
      case 'finanzas':
        return t.success;
      case 'operaciones':
        return t.warning;
      default:
        return t.neutral;
    }
  }

  Widget _rolBadge(String rol, AppThemeData t) {
    final c = _rolColor(rol, t);
    final labels = {
      'admin': 'Admin',
      'gerente': 'Gerente',
      'vendedor': 'Vendedor',
      'finanzas': 'Finanzas',
      'operaciones': 'Operaciones',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: c.withOpacity(0.4)),
      ),
      child: Text(labels[rol] ?? rol,
          style: TextStyle(
              color: c,
              fontWeight: FontWeight.w600,
              fontSize: 12,
              letterSpacing: 0.3)),
    );
  }

  Widget _estatusBadge(String est, AppThemeData t) {
    final c = est == 'activo'
        ? t.success
        : est == 'bloqueado'
            ? t.error
            : t.neutral;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: c.withOpacity(0.4)),
      ),
      child: Text(est.toUpperCase(),
          style: TextStyle(
              color: c,
              fontWeight: FontWeight.w600,
              fontSize: 11,
              letterSpacing: 0.4)),
    );
  }

  // ── Columnas PlutoGrid ────────────────────────────────────────────────────────
  List<PlutoColumn> _columns(AppThemeData t) => [
        PlutoColumn(
          title: 'Nombre',
          field: 'nombre',
          type: PlutoColumnType.text(),
          width: 220,
          renderer: (r) => Row(children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: t.primary.withOpacity(0.15),
              child: Text(
                r.cell.value.toString().substring(0, 1).toUpperCase(),
                style: TextStyle(
                    color: t.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
                child: Text(r.cell.value.toString(),
                    style: TextStyle(
                        color: t.textPrimary,
                        fontWeight: FontWeight.w500,
                        fontSize: 13),
                    overflow: TextOverflow.ellipsis)),
          ]),
        ),
        PlutoColumn(
          title: 'Email',
          field: 'email',
          type: PlutoColumnType.text(),
          width: 220,
          renderer: (r) => Text(r.cell.value.toString(),
              style: TextStyle(color: t.textSecondary, fontSize: 13),
              overflow: TextOverflow.ellipsis),
        ),
        PlutoColumn(
          title: 'Rol',
          field: 'rol',
          type: PlutoColumnType.text(),
          width: 130,
          renderer: (r) => _rolBadge(r.cell.value.toString(), t),
        ),
        PlutoColumn(
          title: 'Último acceso',
          field: 'acceso',
          type: PlutoColumnType.text(),
          width: 155,
          renderer: (r) => Text(r.cell.value.toString(),
              style: TextStyle(color: t.textSecondary, fontSize: 12)),
        ),
        PlutoColumn(
          title: 'Estatus',
          field: 'estatus',
          type: PlutoColumnType.text(),
          width: 110,
          renderer: (r) => _estatusBadge(r.cell.value.toString(), t),
        ),
        PlutoColumn(
          title: 'Acciones',
          field: '_obj',
          type: PlutoColumnType.text(),
          width: 145,
          enableSorting: false,
          enableContextMenu: false,
          renderer: (r) {
            final u = r.cell.value as UsuarioSistema;
            return Row(children: [
              _actionBtn(Icons.edit_outlined, t.info, () => _editarDialog(u)),
              const SizedBox(width: 4),
              _actionBtn(
                u.estatus == 'activo'
                    ? Icons.lock_outlined
                    : Icons.lock_open_outlined,
                u.estatus == 'activo' ? t.error : t.success,
                () => _toggleEstatus(u),
              ),
            ]);
          },
        ),
      ];

  Widget _actionBtn(IconData icon, Color color, VoidCallback onTap) => InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 16, color: color),
        ),
      );

  PlutoGridConfiguration _gridConfig(AppThemeData t) => PlutoGridConfiguration(
        style: PlutoGridStyleConfig(
          gridBackgroundColor: t.surface,
          rowColor: t.surface,
          oddRowColor:
              t.isDark ? const Color(0xFF1E3349) : const Color(0xFFF9FBFD),
          activatedColor: t.primary.withOpacity(0.08),
          borderColor: t.border,
          gridBorderColor: t.border,
          columnTextStyle: TextStyle(
              color: t.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 12),
          cellTextStyle: TextStyle(color: t.textPrimary, fontSize: 13),
        ),
        columnSize: const PlutoGridColumnSizeConfig(
            autoSizeMode: PlutoAutoSizeMode.scale),
      );

  // ── Dialogs ───────────────────────────────────────────────────────────────────
  void _nuevoDialog() {
    final nombreCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    String rolStr = 'vendedor';
    final t = AppTheme.of(context);
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
          builder: (ctx, setSt) => AlertDialog(
                backgroundColor: t.surface,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                title: Text('Nuevo Usuario',
                    style: TextStyle(
                        color: t.textPrimary, fontWeight: FontWeight.w700)),
                content: SizedBox(
                    width: 380,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      _dialogField(t, 'Nombre completo', nombreCtrl),
                      const SizedBox(height: 12),
                      _dialogField(t, 'Correo electrónico', emailCtrl),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: rolStr,
                        decoration: _dialogInputDec(t, 'Rol'),
                        dropdownColor: t.surface,
                        style: TextStyle(color: t.textPrimary, fontSize: 13),
                        items: [
                          'admin',
                          'gerente',
                          'vendedor',
                          'finanzas',
                          'operaciones'
                        ]
                            .map((r) => DropdownMenuItem(
                                value: r,
                                child: Row(children: [
                                  Container(
                                      width: 10,
                                      height: 10,
                                      margin: const EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(
                                          color: _rolColor(r, t),
                                          shape: BoxShape.circle)),
                                  Text(_capitalize(r)),
                                ])))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setSt(() => rolStr = v);
                        },
                      ),
                    ])),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text('Cancelar',
                        style: TextStyle(color: t.textSecondary)),
                  ),
                  FilledButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      if (nombreCtrl.text.trim().isEmpty) return;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                            'Usuario "${nombreCtrl.text.trim()}" creado con rol ${_capitalize(rolStr)}'),
                        backgroundColor: t.success,
                      ));
                    },
                    style: FilledButton.styleFrom(backgroundColor: t.primary),
                    child: const Text('Crear',
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              )),
    );
  }

  void _editarDialog(UsuarioSistema u) {
    final t = AppTheme.of(context);
    final nombreCtrl = TextEditingController(text: u.nombre);
    final emailCtrl = TextEditingController(text: u.email);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text('Editar Usuario',
            style:
                TextStyle(color: t.textPrimary, fontWeight: FontWeight.w700)),
        content: SizedBox(
            width: 380,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              _dialogField(t, 'Nombre completo', nombreCtrl),
              const SizedBox(height: 12),
              _dialogField(t, 'Correo electrónico', emailCtrl),
              const SizedBox(height: 12),
              _rolBadge(u.rol, t),
            ])),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child:
                  Text('Cancelar', style: TextStyle(color: t.textSecondary))),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: const Text('Usuario actualizado correctamente'),
                backgroundColor: t.success,
              ));
            },
            style: FilledButton.styleFrom(backgroundColor: t.primary),
            child: const Text('Guardar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _toggleEstatus(UsuarioSistema u) {
    final t = AppTheme.of(context);
    final nuevoEstatus = u.estatus == 'activo' ? 'bloqueado' : 'activo';
    setState(() {
      final idx = _usuarios.indexWhere((x) => x.id == u.id);
      if (idx >= 0) {
        _usuarios[idx] = UsuarioSistema(
          id: u.id,
          nombre: u.nombre,
          email: u.email,
          rol: u.rol,
          estatus: nuevoEstatus,
          ultimoAcceso: u.ultimoAcceso,
          permisos: u.permisos,
        );
        _rows = _buildRows(_usuarios);
        _sm?.resetCurrentState();
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
          '${u.nombre} — Estatus cambiado a ${nuevoEstatus.toUpperCase()}'),
      backgroundColor: nuevoEstatus == 'activo' ? t.success : t.error,
    ));
  }

  Widget _dialogField(
          AppThemeData t, String label, TextEditingController ctrl) =>
      TextField(
        controller: ctrl,
        decoration: _dialogInputDec(t, label),
        style: TextStyle(color: t.textPrimary, fontSize: 13),
      );

  InputDecoration _dialogInputDec(AppThemeData t, String label) =>
      InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: t.textSecondary, fontSize: 13),
        isDense: true,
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      );

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  // ── Build ─────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;

    // Conteos por rol
    final counts = <String, int>{};
    for (final u in _usuarios) counts[u.rol] = (counts[u.rol] ?? 0) + 1;
    final todos = _usuarios.length;
    final activos = _usuarios.where((u) => u.estatus == 'activo').length;

    return ColoredBox(
      color: t.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ────────────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text('Usuarios y Roles', style: AppTheme.h1(t)),
                      const SizedBox(height: 2),
                      Text('$activos activos de $todos usuarios registrados',
                          style: AppTheme.label(t)
                              .copyWith(color: t.textSecondary)),
                    ])),
                FilledButton.icon(
                  onPressed: _nuevoDialog,
                  icon: const Icon(Icons.person_add_outlined, size: 17),
                  label: const Text('Nuevo Usuario'),
                  style: FilledButton.styleFrom(
                    backgroundColor: t.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Chips de roles ─────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Wrap(spacing: 10, runSpacing: 8, children: [
              _rolKpiChip(t, 'Admin', 'admin', counts['admin'] ?? 0),
              _rolKpiChip(t, 'Gerente', 'gerente', counts['gerente'] ?? 0),
              _rolKpiChip(t, 'Vendedor', 'vendedor', counts['vendedor'] ?? 0),
              _rolKpiChip(t, 'Finanzas', 'finanzas', counts['finanzas'] ?? 0),
              _rolKpiChip(
                  t, 'Operaciones', 'operaciones', counts['operaciones'] ?? 0),
            ]),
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
    if (_usuarios.isEmpty) {
      return Center(child: Text('Sin usuarios', style: AppTheme.label(t)));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: _usuarios.length,
      itemBuilder: (_, i) {
        final u = _usuarios[i];
        return MobileInfoCard(
          t: t,
          title: u.nombre,
          subtitle: u.email,
          badge: _rolBadge(u.rol, t),
          badge2: _estatusBadge(u.estatus, t),
          fields: [
            ('Rol', u.rol),
            ('Último Acceso', dateTimeFormat(u.ultimoAcceso)),
          ],
        );
      },
    );
  }

  Widget _rolKpiChip(AppThemeData t, String label, String rol, int count) {
    final c = _rolColor(rol, t);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: c.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c.withOpacity(0.3)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label,
            style:
                TextStyle(color: c, fontWeight: FontWeight.w600, fontSize: 12)),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
              color: c.withOpacity(0.2),
              borderRadius: BorderRadius.circular(4)),
          child: Text('$count',
              style: TextStyle(
                  color: c, fontWeight: FontWeight.w800, fontSize: 11)),
        ),
      ]),
    );
  }
}
