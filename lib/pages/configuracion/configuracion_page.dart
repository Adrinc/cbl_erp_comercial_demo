import 'package:flutter/material.dart';
import 'package:nethive_neo/theme/theme.dart';

class ConfiguracionPage extends StatefulWidget {
  const ConfiguracionPage({super.key});
  @override
  State<ConfiguracionPage> createState() => _ConfiguracionPageState();
}

class _ConfiguracionPageState extends State<ConfiguracionPage> {
  // ── Empresa ──────────────────────────────────────────────────────────────────
  final _nombreCtrl =
      TextEditingController(text: 'Distribuidora Nexo S.A. de C.V.');
  final _rfcCtrl = TextEditingController(text: 'DNE980715AB1');
  final _calleCtrl =
      TextEditingController(text: 'Av. Insurgentes Sur 1898, Piso 4');
  final _ciudadCtrl =
      TextEditingController(text: 'Ciudad de México, CDMX, 03900');
  final _telefonoCtrl = TextEditingController(text: '55-8800-9900');
  final _emailCtrl =
      TextEditingController(text: 'contacto@distribuidoranexo.mx');

  // ── Condiciones de pago ──────────────────────────────────────────────────────
  final List<int> _condPago = [30, 60, 90];
  final _nuevoPlazoCtrl = TextEditingController();

  // ── Categorías ───────────────────────────────────────────────────────────────
  final List<String> _categorias = [
    'Conductores',
    'Protección',
    'Tableros',
    'Canalización',
    'Iluminación',
    'Automatización',
    'Herramientas',
    'Accesorios',
  ];
  final _nuevaCatCtrl = TextEditingController();

  // ── Zonas de vendedores ──────────────────────────────────────────────────────
  final List<String> _zonas = [
    'Norte',
    'Sur',
    'Centro',
    'Bajío',
    'Noreste',
    'Occidente',
    'Sureste',
    'CDMX Norte',
    'CDMX Sur',
    'Golfo',
  ];
  final _nuevaZonaCtrl = TextEditingController();

  // ── Parámetros fiscales ──────────────────────────────────────────────────────
  double _ivaPct = 16.0;
  bool _cfdiActivo = true;
  String _serie = 'A';
  final _folioCtrl = TextEditingController(text: '1');

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _rfcCtrl.dispose();
    _calleCtrl.dispose();
    _ciudadCtrl.dispose();
    _telefonoCtrl.dispose();
    _emailCtrl.dispose();
    _nuevoPlazoCtrl.dispose();
    _nuevaCatCtrl.dispose();
    _nuevaZonaCtrl.dispose();
    _folioCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Row(children: [
        Icon(Icons.check_circle_outline, color: Colors.white),
        SizedBox(width: 10),
        Text('Configuración guardada correctamente'),
      ]),
      backgroundColor: AppTheme.of(context).success,
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    return ColoredBox(
      color: t.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Configuración del Sistema', style: AppTheme.h1(t)),
            const SizedBox(height: 4),
            Text('Parámetros generales de Distribuidora Nexo S.A. de C.V.',
                style: AppTheme.label(t).copyWith(color: t.textSecondary)),
            const SizedBox(height: 24),

            // ── Datos de la empresa ────────────────────────────────────────────
            _seccion(
                t, 'Datos de la Empresa', Icons.business_outlined, t.primary, [
              _row2([
                _field(t, 'Razón Social', _nombreCtrl),
                _field(t, 'RFC', _rfcCtrl),
              ]),
              _row2([
                _field(t, 'Correo electrónico', _emailCtrl),
                _field(t, 'Teléfono', _telefonoCtrl),
              ]),
              _field(t, 'Calle, número y colonia', _calleCtrl),
              _field(t, 'Ciudad, Estado y C.P.', _ciudadCtrl),
            ]),
            const SizedBox(height: 20),

            // ── Condiciones de pago ────────────────────────────────────────────
            _seccion(t, 'Condiciones de Pago (días)',
                Icons.calendar_today_outlined, t.info, [
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ..._condPago.map((d) => Chip(
                        label: Text('$d días',
                            style: TextStyle(
                                color: t.info,
                                fontWeight: FontWeight.w600,
                                fontSize: 13)),
                        backgroundColor: t.infoSoft,
                        side: BorderSide(color: t.info.withOpacity(0.35)),
                        deleteIcon: Icon(Icons.close,
                            size: 16, color: t.error.withOpacity(0.8)),
                        onDeleted: _condPago.length > 1
                            ? () => setState(() => _condPago.remove(d))
                            : null,
                      )),
                  SizedBox(
                    width: 130,
                    child: _fieldInline(t, '+ Agregar plazo', _nuevoPlazoCtrl,
                        keyboard: TextInputType.number,
                        onSubmit: _agregarPlazo),
                  ),
                ],
              ),
            ]),
            const SizedBox(height: 20),

            // ── Categorías y Zonas ─────────────────────────────────────────────
            LayoutBuilder(builder: (ctx, bc) {
              final wide = bc.maxWidth > 680;
              final catWidget = _seccionLista(
                  t,
                  'Categorías de Productos',
                  Icons.category_outlined,
                  t.warning,
                  _categorias,
                  _nuevaCatCtrl,
                  _agregarCategoria,
                  _eliminarCategoria);
              final zonaWidget = _seccionLista(
                  t,
                  'Zonas de Vendedores',
                  Icons.map_outlined,
                  t.indigo,
                  _zonas,
                  _nuevaZonaCtrl,
                  _agregarZona,
                  _eliminarZona);
              return wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          Expanded(child: catWidget),
                          const SizedBox(width: 20),
                          Expanded(child: zonaWidget),
                        ])
                  : Column(children: [
                      catWidget,
                      const SizedBox(height: 20),
                      zonaWidget
                    ]);
            }),
            const SizedBox(height: 20),

            // ── Parámetros Fiscales ────────────────────────────────────────────
            _seccion(
                t, 'Parámetros Fiscales', Icons.gavel_outlined, t.success, [
              LayoutBuilder(builder: (ctx, bc) {
                final wide = bc.maxWidth > 600;
                return wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Expanded(child: _ivaSlider(t)),
                            const SizedBox(width: 24),
                            Expanded(child: _folioSerie(t)),
                          ])
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            _ivaSlider(t),
                            const SizedBox(height: 16),
                            _folioSerie(t)
                          ]);
              }),
              const SizedBox(height: 16),
              Row(children: [
                Switch(
                  value: _cfdiActivo,
                  activeColor: t.success,
                  onChanged: (v) => setState(() => _cfdiActivo = v),
                ),
                const SizedBox(width: 8),
                Text('Timbrado CFDI activo (simulado)',
                    style: TextStyle(color: t.textPrimary, fontSize: 13)),
                const SizedBox(width: 12),
                _badge(_cfdiActivo ? 'ACTIVO' : 'INACTIVO',
                    _cfdiActivo ? t.success : t.error),
              ]),
            ]),
            const SizedBox(height: 28),

            // ── Guardar ────────────────────────────────────────────────────────
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: _guardar,
                icon: const Icon(Icons.save_outlined, size: 18),
                label: const Text('Guardar Configuración'),
                style: FilledButton.styleFrom(
                  backgroundColor: t.primary,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  textStyle: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Widgets de sección ───────────────────────────────────────────────────────
  Widget _seccion(AppThemeData t, String title, IconData icon, Color accent,
      List<Widget> children) {
    return Container(
      decoration: AppTheme.cardDecoration(t),
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: accent, size: 18),
          ),
          const SizedBox(width: 12),
          Text(title,
              style: TextStyle(
                  color: t.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 15)),
        ]),
        Divider(height: 24, color: t.border),
        ...children,
      ]),
    );
  }

  Widget _seccionLista(
      AppThemeData t,
      String title,
      IconData icon,
      Color accent,
      List<String> items,
      TextEditingController ctrl,
      VoidCallback onAdd,
      Function(String) onDel) {
    return _seccion(t, title, icon, accent, [
      ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(children: [
              Icon(Icons.drag_indicator_outlined,
                  size: 16, color: t.textDisabled),
              const SizedBox(width: 8),
              Expanded(
                  child: Text(item,
                      style: TextStyle(color: t.textPrimary, fontSize: 13))),
              InkWell(
                borderRadius: BorderRadius.circular(4),
                onTap: items.length > 1 ? () => onDel(item) : null,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(Icons.close,
                      size: 14,
                      color: items.length > 1
                          ? t.error.withOpacity(0.7)
                          : t.textDisabled),
                ),
              ),
            ]),
          )),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(child: _fieldInline(t, 'Agregar...', ctrl, onSubmit: onAdd)),
        const SizedBox(width: 8),
        FilledButton(
          onPressed: onAdd,
          style: FilledButton.styleFrom(
            backgroundColor: accent,
            minimumSize: const Size(38, 37),
            padding: EdgeInsets.zero,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Icon(Icons.add, size: 18, color: Colors.white),
        ),
      ]),
    ]);
  }

  Widget _field(AppThemeData t, String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: TextStyle(
                color: t.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 5),
        TextField(
          controller: ctrl,
          decoration: _inputDec(t),
          style: TextStyle(color: t.textPrimary, fontSize: 13),
        ),
      ]),
    );
  }

  Widget _fieldInline(AppThemeData t, String hint, TextEditingController ctrl,
      {TextInputType? keyboard, VoidCallback? onSubmit}) {
    return TextField(
      controller: ctrl,
      keyboardType: keyboard,
      decoration: _inputDec(t).copyWith(
          hintText: hint,
          isDense: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 9)),
      style: TextStyle(color: t.textPrimary, fontSize: 13),
      onSubmitted: onSubmit != null ? (_) => onSubmit() : null,
    );
  }

  InputDecoration _inputDec(AppThemeData t) => InputDecoration(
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
        fillColor: t.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      );

  Widget _row2(List<Widget> children) {
    return LayoutBuilder(builder: (ctx, bc) {
      if (bc.maxWidth > 480 && children.length == 2) {
        return Row(children: [
          Expanded(child: children[0]),
          const SizedBox(width: 16),
          Expanded(child: children[1])
        ]);
      }
      return Column(children: children);
    });
  }

  Widget _ivaSlider(AppThemeData t) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Tasa de IVA',
          style: TextStyle(
              color: t.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500)),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(
            child: Slider(
          value: _ivaPct,
          min: 0,
          max: 32,
          divisions: 8,
          label: '${_ivaPct.toStringAsFixed(0)}%',
          activeColor: t.success,
          onChanged: (v) => setState(() => _ivaPct = v),
        )),
        _badge('${_ivaPct.toStringAsFixed(0)} %', t.success),
      ]),
    ]);
  }

  Widget _folioSerie(AppThemeData t) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Foliado de documentos',
          style: TextStyle(
              color: t.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500)),
      const SizedBox(height: 8),
      Row(children: [
        SizedBox(
          width: 90,
          child: TextField(
            controller: _folioCtrl,
            keyboardType: TextInputType.number,
            decoration: _inputDec(t).copyWith(labelText: 'Inicio'),
            style: TextStyle(color: t.textPrimary, fontSize: 13),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: DropdownButtonFormField<String>(
          value: _serie,
          items: ['A', 'B', 'C', 'D']
              .map((o) => DropdownMenuItem(value: o, child: Text('Serie $o')))
              .toList(),
          onChanged: (v) {
            if (v != null) setState(() => _serie = v);
          },
          decoration: _inputDec(t).copyWith(labelText: 'Serie'),
          style: TextStyle(color: t.textPrimary, fontSize: 13),
          dropdownColor: t.surface,
        )),
      ]),
    ]);
  }

  Widget _badge(String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Text(text,
            style: TextStyle(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 12,
                letterSpacing: 0.3)),
      );

  // ─── Acciones ─────────────────────────────────────────────────────────────────
  void _agregarPlazo() {
    final v = int.tryParse(_nuevoPlazoCtrl.text.trim());
    if (v != null && v > 0 && !_condPago.contains(v))
      setState(() {
        _condPago.add(v);
        _condPago.sort();
      });
    _nuevoPlazoCtrl.clear();
  }

  void _agregarCategoria() {
    final v = _nuevaCatCtrl.text.trim();
    if (v.isNotEmpty && !_categorias.contains(v))
      setState(() => _categorias.add(v));
    _nuevaCatCtrl.clear();
  }

  void _eliminarCategoria(String s) => setState(() => _categorias.remove(s));

  void _agregarZona() {
    final v = _nuevaZonaCtrl.text.trim();
    if (v.isNotEmpty && !_zonas.contains(v)) setState(() => _zonas.add(v));
    _nuevaZonaCtrl.clear();
  }

  void _eliminarZona(String s) => setState(() => _zonas.remove(s));
}
