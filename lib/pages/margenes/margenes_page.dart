// lib/pages/margenes/margenes_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class MargenesPage extends StatefulWidget {
  const MargenesPage({super.key});
  @override
  State<MargenesPage> createState() => _MargenesPageState();
}

class _MargenesPageState extends State<MargenesPage> {
  bool _sortAsc = false; // ordenar por margen % descendente por defecto
  bool _openCategoria = false;
  bool _openProductos = false;

  List<Producto> get _productosOrdenados {
    final lista = List<Producto>.from(MockData.productos);
    lista.sort((a, b) => _sortAsc
        ? a.margenPct.compareTo(b.margenPct)
        : b.margenPct.compareTo(a.margenPct));
    return lista;
  }

  List<Producto> get _top15 => _productosOrdenados
      .where((p) => p.estatus != 'descontinuado')
      .take(15)
      .toList();

  // ── Margen por categoría ───────────────────────────────────────────────────
  List<Map<String, dynamic>> get _margenCategoria {
    final Map<String, List<double>> map = {};
    for (final p in MockData.productos.where((p) => p.estatus == 'activo')) {
      map.putIfAbsent(p.categoria, () => []).add(p.margenPct);
    }
    return map.entries.map((e) {
      final avg = e.value.fold(0.0, (s, v) => s + v) / e.value.length;
      return {'cat': e.key, 'avg': avg, 'n': e.value.length};
    }).toList()
      ..sort((a, b) => (b['avg'] as double).compareTo(a['avg'] as double));
  }

  // ── Datos de margen mensual para gráfica de línea ─────────────────────────
  List<PuntoMensual> get _margenMensual => MockData.ventasMensuales;

  final _nFmt = NumberFormat.compact(locale: 'es_MX');

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    return ColoredBox(
      color: t.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Márgenes', style: AppTheme.h1(t)),
            const SizedBox(height: 20),
            // ── Gráficas ─────────────────────────────────────────────────────
            if (isMobile)
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _chartCard(t, 'Top Productos por Margen Bruto (\$)',
                    _barTop15(t), 220),
                const SizedBox(height: 12),
                _chartCard(t, 'Evolución Margen % — últimos 12 meses',
                    _lineaMargen(t), 200),
              ])
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      flex: 3,
                      child: _chartCard(
                          t,
                          'Top Productos por Margen Bruto (\$)',
                          _barTop15(t),
                          280)),
                  const SizedBox(width: 16),
                  Expanded(
                      flex: 2,
                      child: _chartCard(
                          t,
                          'Evolución Margen % — últimos 12 meses',
                          _lineaMargen(t),
                          280)),
                ],
              ),
            const SizedBox(height: 16),
            // ── Margen por categoría ──────────────────────────────────────────
            if (isMobile)
              _mobileCollapsible(
                t,
                'Margen Promedio por Categoría',
                _openCategoria,
                () => setState(() => _openCategoria = !_openCategoria),
                _mobileCategoriaCards(t),
              )
            else
              _tablaCategoria(t),
            const SizedBox(height: 16),
            // ── Detalle productos ─────────────────────────────────────────────
            if (isMobile)
              _mobileCollapsible(
                t,
                'Detalle por Producto',
                _openProductos,
                () => setState(() => _openProductos = !_openProductos),
                _mobileProductosCards(t),
              )
            else
              _tablaProductos(t),
          ],
        ),
      ),
    );
  }

  // ── Collapsible mobile ────────────────────────────────────────────────────
  Widget _mobileCollapsible(AppThemeData t, String title, bool open,
      VoidCallback onToggle, List<Widget> cards) {
    return Container(
      decoration: AppTheme.cardDecoration(t),
      child: Column(children: [
        InkWell(
          onTap: onToggle,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(children: [
              Expanded(child: Text(title, style: AppTheme.h2(t))),
              AnimatedRotation(
                turns: open ? 0.5 : 0,
                duration: const Duration(milliseconds: 250),
                child: Icon(Icons.keyboard_arrow_down, color: t.textSecondary),
              ),
            ]),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          child: open
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(height: 1, color: t.border),
                    ...cards,
                    const SizedBox(height: 8),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ]),
    );
  }

  // ── Mobile: tarjetas por categoría ───────────────────────────────────────
  List<Widget> _mobileCategoriaCards(AppThemeData t) {
    return _margenCategoria.map((d) {
      final avg = (d['avg'] as double);
      final n = (d['n'] as int);
      final color = avg >= 30
          ? t.success
          : avg >= 15
              ? t.warning
              : t.error;
      final nivel = avg >= 30
          ? 'Bueno'
          : avg >= 15
              ? 'Aceptable'
              : 'Bajo';
      return MobileInfoCard(
        t: t,
        title: d['cat'] as String,
        subtitle: '$n productos activos',
        badge: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: color.withValues(alpha: 0.35)),
          ),
          child: Text('${avg.toStringAsFixed(1)} %  —  $nivel',
              style: TextStyle(
                  color: color, fontWeight: FontWeight.w600, fontSize: 11)),
        ),
        fields: [
          ('Margen promedio', '${avg.toStringAsFixed(1)} %'),
          ('SKUs activos', '$n productos'),
          ('Nivel', nivel),
        ],
      );
    }).toList();
  }

  // ── Mobile: tarjetas por producto ─────────────────────────────────────────
  List<Widget> _mobileProductosCards(AppThemeData t) {
    return _productosOrdenados.map((p) {
      final margenPeso = p.precioLista - p.costo;
      final color = p.margenPct >= 30
          ? t.success
          : p.margenPct >= 15
              ? t.warning
              : t.error;
      return MobileInfoCard(
        t: t,
        title: p.clave,
        subtitle: p.descripcion,
        badge: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: color.withValues(alpha: 0.35)),
          ),
          child: Text('${p.margenPct.toStringAsFixed(1)} %',
              style: TextStyle(
                  color: color, fontWeight: FontWeight.w700, fontSize: 11)),
        ),
        fields: [
          ('Precio Lista', moneyFormat(p.precioLista)),
          ('Costo', moneyFormat(p.costo)),
          ('Margen \$', moneyFormat(margenPeso)),
          ('Estatus', p.estatus),
        ],
      );
    }).toList();
  }

  Widget _chartCard(AppThemeData t, String title, Widget chart, double h) =>
      Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration(t),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppTheme.h2(t)),
          const SizedBox(height: 12),
          SizedBox(height: h, child: chart),
        ]),
      );

  // ── Barras top 15 ─────────────────────────────────────────────────────────
  Widget _barTop15(AppThemeData t) {
    final data = _top15;
    return SfCartesianChart(
      backgroundColor: Colors.transparent,
      plotAreaBorderWidth: 0,
      primaryXAxis: const CategoryAxis(
        labelStyle: TextStyle(fontSize: 9),
        labelRotation: -30,
        majorGridLines: MajorGridLines(width: 0),
        majorTickLines: MajorTickLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        numberFormat: _nFmt,
        labelStyle: TextStyle(color: t.textSecondary, fontSize: 10),
        axisLine: const AxisLine(width: 0),
        majorGridLines:
            MajorGridLines(color: t.border, width: 1, dashArray: [4, 4]),
        majorTickLines: const MajorTickLines(width: 0),
      ),
      tooltipBehavior: TooltipBehavior(enable: true),
      series: [
        ColumnSeries<Producto, String>(
          animationDuration: 0,
          borderRadius: BorderRadius.circular(4),
          dataSource: data,
          xValueMapper: (p, _) => p.clave,
          yValueMapper: (p, _) => (p.precioLista - p.costo),
          pointColorMapper: (p, _) => p.margenPct >= 30
              ? t.success
              : p.margenPct >= 15
                  ? t.warning
                  : t.error,
        ),
      ],
    );
  }

  // ── Línea margen mensual ──────────────────────────────────────────────────
  Widget _lineaMargen(AppThemeData t) {
    final data = _margenMensual;
    return SfCartesianChart(
      backgroundColor: Colors.transparent,
      plotAreaBorderWidth: 0,
      primaryXAxis: const CategoryAxis(
        labelStyle: TextStyle(fontSize: 10),
        majorGridLines: MajorGridLines(width: 0),
        majorTickLines: MajorTickLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        labelFormat: '{value} %',
        labelStyle: TextStyle(color: t.textSecondary, fontSize: 10),
        axisLine: const AxisLine(width: 0),
        majorGridLines:
            MajorGridLines(color: t.border, width: 1, dashArray: [4, 4]),
        majorTickLines: const MajorTickLines(width: 0),
        minimum: 28,
        maximum: 38,
        interval: 2,
      ),
      tooltipBehavior: TooltipBehavior(enable: true),
      series: [
        SplineSeries<PuntoMensual, String>(
          name: 'Margen %',
          color: t.indigo,
          width: 2.5,
          animationDuration: 0,
          markerSettings: MarkerSettings(
              isVisible: true,
              shape: DataMarkerType.circle,
              width: 5,
              height: 5,
              color: t.indigo,
              borderColor: t.surface,
              borderWidth: 1.5),
          dataSource: data,
          xValueMapper: (p, _) => p.mes,
          yValueMapper: (p, _) => p.margenPct,
        ),
      ],
    );
  }

  // ── Tabla margen por categoría ────────────────────────────────────────────
  Widget _tablaCategoria(AppThemeData t) {
    final data = _margenCategoria;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(t),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Margen Promedio por Categoría', style: AppTheme.h2(t)),
        const SizedBox(height: 14),
        // Encabezado
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: t.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(children: [
            _th(t, 'Categoría', flex: 3),
            _th(t, 'SKUs activos', flex: 2),
            _th(t, 'Margen % promedio', flex: 2),
            _th(t, 'Nivel', flex: 2),
          ]),
        ),
        const SizedBox(height: 4),
        ...data.asMap().entries.map((e) {
          final odd = e.key.isEven;
          final d = e.value;
          final avg = (d['avg'] as double);
          final n = (d['n'] as int);
          final color = avg >= 30
              ? t.success
              : avg >= 15
                  ? t.warning
                  : t.error;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: odd ? t.background : Colors.transparent,
            child: Row(children: [
              _td(t, d['cat'] as String, flex: 3, bold: true),
              _td(t, '$n productos', flex: 2),
              Expanded(
                  flex: 2,
                  child: Text('${avg.toStringAsFixed(1)} %',
                      style: TextStyle(
                          fontSize: 13,
                          color: color,
                          fontWeight: FontWeight.w600))),
              Expanded(
                  flex: 2,
                  child: Row(children: [
                    Icon(
                        avg >= 30
                            ? Icons.trending_up
                            : avg >= 15
                                ? Icons.trending_flat
                                : Icons.trending_down,
                        color: color,
                        size: 16),
                    const SizedBox(width: 4),
                    Text(
                        avg >= 30
                            ? 'Bueno'
                            : avg >= 15
                                ? 'Aceptable'
                                : 'Bajo',
                        style: TextStyle(
                            color: color,
                            fontSize: 12,
                            fontWeight: FontWeight.w500)),
                  ])),
            ]),
          );
        }),
      ]),
    );
  }

  // ── Tabla detalle productos ────────────────────────────────────────────────
  Widget _tablaProductos(AppThemeData t) {
    final productos = _productosOrdenados;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(t),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Detalle por Producto', style: AppTheme.h2(t)),
          TextButton.icon(
            icon: Icon(_sortAsc ? Icons.arrow_upward : Icons.arrow_downward,
                size: 14, color: t.primary),
            label: Text('Margen %',
                style: TextStyle(fontSize: 12, color: t.primary)),
            onPressed: () => setState(() => _sortAsc = !_sortAsc),
          ),
        ]),
        const SizedBox(height: 12),
        // Encabezado
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: t.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(children: [
            _th(t, 'SKU', flex: 1),
            _th(t, 'Descripción', flex: 4),
            _th(t, 'Precio Lista', flex: 2),
            _th(t, 'Costo', flex: 2),
            _th(t, 'Margen \$', flex: 2),
            _th(t, 'Margen %', flex: 1),
            _th(t, 'Estatus', flex: 1),
          ]),
        ),
        const SizedBox(height: 4),
        ...productos.asMap().entries.map((e) {
          final odd = e.key.isEven;
          final p = e.value;
          final margenPeso = p.precioLista - p.costo;
          final color = p.margenPct >= 30
              ? t.success
              : p.margenPct >= 15
                  ? t.warning
                  : t.error;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            color: odd ? t.background : Colors.transparent,
            child: Row(children: [
              _td(t, p.clave, flex: 1),
              _td(t, p.descripcion, flex: 4),
              _td(t, moneyFormat(p.precioLista), flex: 2),
              _td(t, moneyFormat(p.costo), flex: 2),
              _td(t, moneyFormat(margenPeso), flex: 2),
              Expanded(
                  flex: 1,
                  child: Text('${p.margenPct.toStringAsFixed(1)} %',
                      style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w700,
                          fontSize: 13))),
              Expanded(flex: 1, child: _badge(t, p.estatus)),
            ]),
          );
        }),
      ]),
    );
  }

  Widget _th(AppThemeData t, String v, {int flex = 1}) =>
      Expanded(flex: flex, child: Text(v, style: AppTheme.tableHeader(t)));

  Widget _td(AppThemeData t, String v, {int flex = 1, bool bold = false}) =>
      Expanded(
          flex: flex,
          child: Text(v,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: 12,
                  color: t.textPrimary,
                  fontWeight: bold ? FontWeight.w600 : FontWeight.w400)));

  Widget _badge(AppThemeData t, String estatus) {
    final (Color fg, Color bg, String lbl) = switch (estatus) {
      'activo' => (t.success, t.successSoft, 'Activo'),
      'agotado' => (t.error, t.errorSoft, 'Agotado'),
      'descontinuado' => (t.neutral, t.border, 'Desc.'),
      _ => (t.neutral, t.border, estatus),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: fg.withValues(alpha: 0.35))),
      child: Text(lbl, style: AppTheme.badgeText(fg)),
    );
  }
}
