// lib/pages/reportes/reportes_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';

class ReportesPage extends StatefulWidget {
  const ReportesPage({super.key});
  @override
  State<ReportesPage> createState() => _ReportesPageState();
}

class _ReportesPageState extends State<ReportesPage> {
  // Período: 'mes' = feb 2026, 'trimestre' = Q1 2026, 'anio' = 2026
  String _periodo = 'mes';

  // Datos filtrados por período para vendedor
  List<Map<String, dynamic>> get _ventasVendedorFiltradas {
    // Para simplificar la demo, mes=datos actuales, trimestre/anio=escalar
    final factor = _periodo == 'mes'
        ? 1.0
        : _periodo == 'trimestre'
            ? 2.8
            : 11.2;
    return MockData.ventasPorVendedor
        .map((v) => {
              ...v,
              'ventas': (v['ventas'] as double) * factor,
            })
        .toList()
      ..sort(
          (a, b) => (b['ventas'] as double).compareTo(a['ventas'] as double));
  }

  // Ventas por categoría (calculadas desde productos mock)
  List<Map<String, dynamic>> get _ventasCategoria {
    final Map<String, double> cats = {};
    for (final p in MockData.productos) {
      final venta = p.precioLista * (p.stockDisponible * 0.15); // simulado
      cats[p.categoria] = (cats[p.categoria] ?? 0) + venta;
    }
    final factor = _periodo == 'mes'
        ? 1.0
        : _periodo == 'trimestre'
            ? 2.8
            : 11.2;
    return cats.entries
        .map((e) => {'cat': e.key, 'ventas': e.value * factor})
        .toList()
      ..sort(
          (a, b) => (b['ventas'] as double).compareTo(a['ventas'] as double));
  }

  // Solo datos de 2026 para la gráfica de área
  List<PuntoMensual> get _datosMensuales {
    final todos = MockData.ventasMensuales;
    if (_periodo == 'mes') return [todos.last];
    if (_periodo == 'trimestre') return todos.sublist(9); // Oct-Feb
    return todos; // todos los 12
  }

  // Tabla de cobranza (facturado vs cobrado)
  List<PuntoMensual> get _cobranzaTabla {
    if (_periodo == 'mes') return [MockData.ventasMensuales.last];
    if (_periodo == 'trimestre') return MockData.ventasMensuales.sublist(9);
    return MockData.ventasMensuales;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    return ColoredBox(
      color: t.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header + selector + exportar ──────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Reportes', style: AppTheme.h1(t)),
                Row(children: [
                  _exportBtn(t, 'Exportar PDF', Icons.picture_as_pdf_outlined,
                      t.error),
                  const SizedBox(width: 8),
                  _exportBtn(t, 'Exportar Excel', Icons.table_chart_outlined,
                      t.success),
                ]),
              ],
            ),
            const SizedBox(height: 16),
            // ── Selector período ──────────────────────────────────────────────
            _selectorPeriodo(t),
            const SizedBox(height: 20),
            // ── Gráfica de área: ventas mensuales ─────────────────────────────
            _chartCard(
                t, 'Ventas vs Cobrado ${_tituloPeriodo}', _areaVentas(t), 260),
            const SizedBox(height: 16),
            // ── Row: Ventas por vendedor + Categoría ─────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: _chartCard(
                        t, 'Ventas por Vendedor', _barVendedor(t), 280)),
                const SizedBox(width: 16),
                Expanded(
                    child: _chartCard(
                        t, 'Ventas por Categoría', _barCategoria(t), 280)),
              ],
            ),
            const SizedBox(height: 16),
            // ── Tabla cobranza ────────────────────────────────────────────────
            _tablaCobranza(t),
          ],
        ),
      ),
    );
  }

  String get _tituloPeriodo {
    if (_periodo == 'mes') return '— Feb 2026';
    if (_periodo == 'trimestre') return '— Q1 2026';
    return '— 2026';
  }

  // ── Selector período ─────────────────────────────────────────────────────
  Widget _selectorPeriodo(AppThemeData t) {
    const opts = [
      ('mes', 'Mes actual'),
      ('trimestre', 'Trimestre'),
      ('anio', 'Año 2026')
    ];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: t.border),
      ),
      child: Row(
          mainAxisSize: MainAxisSize.min,
          children: opts.map((op) {
            final active = _periodo == op.$1;
            return GestureDetector(
              onTap: () => setState(() => _periodo = op.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: active ? t.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(op.$2,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                      color: active ? Colors.white : t.textSecondary,
                    )),
              ),
            );
          }).toList()),
    );
  }

  // ── Chart card wrapper ────────────────────────────────────────────────────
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

  // ── Gráfica área ventas vs cobrado ────────────────────────────────────────
  Widget _areaVentas(AppThemeData t) {
    final data = _datosMensuales;
    if (data.length == 1) {
      // Mes único: barras comparativas
      return SfCartesianChart(
        backgroundColor: Colors.transparent,
        plotAreaBorderWidth: 0,
        primaryXAxis: const CategoryAxis(
          labelStyle: TextStyle(fontSize: 10),
          majorGridLines: MajorGridLines(width: 0),
          majorTickLines: MajorTickLines(width: 0),
        ),
        primaryYAxis: NumericAxis(
          numberFormat: _nFmt,
          labelStyle: TextStyle(color: t.textSecondary, fontSize: 10),
          axisLine: const AxisLine(width: 0),
          majorGridLines: MajorGridLines(color: Colors.transparent, width: 0),
          majorTickLines: const MajorTickLines(width: 0),
        ),
        tooltipBehavior: TooltipBehavior(enable: true),
        legend: const Legend(
            isVisible: true,
            position: LegendPosition.top,
            alignment: ChartAlignment.near,
            textStyle: TextStyle(fontSize: 11)),
        series: [
          ColumnSeries<PuntoMensual, String>(
            name: 'Ventas',
            color: t.primary,
            dataSource: data,
            xValueMapper: (p, _) => p.mes,
            yValueMapper: (p, _) => p.ventas,
            animationDuration: 0,
          ),
          ColumnSeries<PuntoMensual, String>(
            name: 'Cobrado',
            color: t.success,
            dataSource: data,
            xValueMapper: (p, _) => p.mes,
            yValueMapper: (p, _) => p.cobrado,
            animationDuration: 0,
          ),
        ],
      );
    }
    return SfCartesianChart(
      backgroundColor: Colors.transparent,
      plotAreaBorderWidth: 0,
      primaryXAxis: const CategoryAxis(
        labelStyle: TextStyle(fontSize: 10),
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
      legend: const Legend(
          isVisible: true,
          position: LegendPosition.top,
          alignment: ChartAlignment.near,
          textStyle: TextStyle(fontSize: 11),
          overflowMode: LegendItemOverflowMode.wrap),
      series: [
        SplineAreaSeries<PuntoMensual, String>(
          name: 'Ventas',
          color: t.primary,
          gradient: LinearGradient(colors: [
            t.primary.withValues(alpha: 0.25),
            t.primary.withValues(alpha: 0.02)
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderColor: t.primary,
          borderWidth: 2,
          animationDuration: 0,
          dataSource: data,
          xValueMapper: (p, _) => p.mes,
          yValueMapper: (p, _) => p.ventas,
        ),
        SplineAreaSeries<PuntoMensual, String>(
          name: 'Cobrado',
          color: t.success,
          gradient: LinearGradient(colors: [
            t.success.withValues(alpha: 0.20),
            t.success.withValues(alpha: 0.02)
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderColor: t.success,
          borderWidth: 2,
          animationDuration: 0,
          dataSource: data,
          xValueMapper: (p, _) => p.mes,
          yValueMapper: (p, _) => p.cobrado,
        ),
      ],
    );
  }

  // ── Barras vendedor ───────────────────────────────────────────────────────
  Widget _barVendedor(AppThemeData t) {
    final data = _ventasVendedorFiltradas;
    return SfCartesianChart(
      backgroundColor: Colors.transparent,
      plotAreaBorderWidth: 0,
      primaryXAxis: const CategoryAxis(
        labelStyle: TextStyle(fontSize: 10),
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
        ColumnSeries<Map<String, dynamic>, String>(
          name: 'Ventas',
          color: t.primary,
          borderRadius: BorderRadius.circular(4),
          animationDuration: 0,
          dataSource: data,
          xValueMapper: (d, _) => d['nombre'] as String,
          yValueMapper: (d, _) => d['ventas'] as double,
        ),
      ],
    );
  }

  // ── Barras horizontales categoría ─────────────────────────────────────────
  Widget _barCategoria(AppThemeData t) {
    final data = _ventasCategoria;
    return SfCartesianChart(
      backgroundColor: Colors.transparent,
      plotAreaBorderWidth: 0,
      isTransposed: true,
      primaryXAxis: const CategoryAxis(
        labelStyle: TextStyle(fontSize: 10),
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
        ColumnSeries<Map<String, dynamic>, String>(
          name: 'Ventas',
          color: t.indigo,
          borderRadius: BorderRadius.circular(4),
          animationDuration: 0,
          dataSource: data,
          xValueMapper: (d, _) => d['cat'] as String,
          yValueMapper: (d, _) => d['ventas'] as double,
        ),
      ],
    );
  }

  // ── Tabla cobranza ────────────────────────────────────────────────────────
  Widget _tablaCobranza(AppThemeData t) {
    final datos = _cobranzaTabla;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(t),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Reporte de Cobranza', style: AppTheme.h2(t)),
        const SizedBox(height: 16),
        // Encabezado
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: t.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(children: [
            _thText(t, 'Período', flex: 2),
            _thText(t, 'Facturado', flex: 2),
            _thText(t, 'Cobrado', flex: 2),
            _thText(t, 'Diferencia', flex: 2),
            _thText(t, 'Eficiencia', flex: 1),
          ]),
        ),
        const SizedBox(height: 4),
        // Filas
        ...datos.asMap().entries.map((e) {
          final odd = e.key.isEven;
          final p = e.value;
          final diff = p.ventas - p.cobrado;
          final pct = p.ventas > 0 ? (p.cobrado / p.ventas * 100) : 0.0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: odd ? t.background : Colors.transparent,
            child: Row(children: [
              _tdText(t, '${p.mes} ${p.anio}', flex: 2, bold: true),
              _tdText(t, moneyFormat(p.ventas), flex: 2),
              _tdMoney(t, p.cobrado, t.success, flex: 2),
              _tdMoney(t, diff, diff > 0 ? t.warning : t.success, flex: 2),
              Expanded(
                flex: 1,
                child: Text('${pct.toStringAsFixed(1)} %',
                    style: TextStyle(
                        color: pct >= 90
                            ? t.success
                            : pct >= 70
                                ? t.warning
                                : t.error,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ),
            ]),
          );
        }),
        // Total
        const SizedBox(height: 6),
        Divider(color: t.border),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(children: [
            _tdText(t, 'TOTAL', flex: 2, bold: true),
            _tdText(t, moneyFormat(datos.fold(0.0, (s, p) => s + p.ventas)),
                flex: 2, bold: true),
            _tdMoney(t, datos.fold(0.0, (s, p) => s + p.cobrado), t.success,
                flex: 2, bold: true),
            _tdMoney(t, datos.fold(0.0, (s, p) => s + p.ventas - p.cobrado),
                t.warning,
                flex: 2, bold: true),
            const Expanded(flex: 1, child: SizedBox()),
          ]),
        ),
      ]),
    );
  }

  Widget _thText(AppThemeData t, String v, {int flex = 1}) =>
      Expanded(flex: flex, child: Text(v, style: AppTheme.tableHeader(t)));

  Widget _tdText(AppThemeData t, String v, {int flex = 1, bool bold = false}) =>
      Expanded(
          flex: flex,
          child: Text(v,
              style: TextStyle(
                  fontSize: 13,
                  color: t.textPrimary,
                  fontWeight: bold ? FontWeight.w600 : FontWeight.w400)));

  Widget _tdMoney(AppThemeData t, double v, Color color,
          {int flex = 1, bool bold = false}) =>
      Expanded(
          flex: flex,
          child: Text(moneyFormat(v),
              style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: bold ? FontWeight.w600 : FontWeight.w500)));

  // ── Export button ─────────────────────────────────────────────────────────
  Widget _exportBtn(AppThemeData t, String label, IconData icon, Color color) {
    return OutlinedButton.icon(
      icon: Icon(icon, size: 16, color: color),
      label: Text(label, style: TextStyle(color: color, fontSize: 12)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color.withValues(alpha: 0.5)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$label generado correctamente.',
              style: const TextStyle(color: Colors.white)),
          backgroundColor: color,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      ),
    );
  }

  final _nFmt = NumberFormat.compact(locale: 'es_MX');
}
