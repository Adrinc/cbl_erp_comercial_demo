// lib/pages/dashboard/dashboard_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/helpers/constants.dart';
import 'package:nethive_neo/models/models.dart';
import 'package:nethive_neo/theme/theme.dart';

// ─── Página principal ─────────────────────────────────────────────────────────

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    return ColoredBox(
      color: t.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
        child: LayoutBuilder(
          builder: (ctx, constraints) {
            final wide = constraints.maxWidth > mobileSize;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _KpiGrid(t: t, wide: wide),
                const SizedBox(height: 20),
                wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: _LineChartCard(t: t)),
                          const SizedBox(width: 16),
                          Expanded(flex: 2, child: _DonutCard(t: t)),
                        ],
                      )
                    : Column(children: [
                        _LineChartCard(t: t),
                        const SizedBox(height: 16),
                        _DonutCard(t: t),
                      ]),
                const SizedBox(height: 20),
                _VendedoresBar(t: t),
                const SizedBox(height: 20),
                _AlertasPanel(t: t),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ─── KPI grid ─────────────────────────────────────────────────────────────────

class _KpiGrid extends StatelessWidget {
  final AppThemeData t;
  final bool wide;
  const _KpiGrid({required this.t, required this.wide});

  @override
  Widget build(BuildContext context) {
    final ventas = MockData.ventasMesActual;
    final cobrado = MockData.cobradoMesActual;
    final vencido = MockData.saldoVencidoTotal;
    final cots = MockData.cotizacionesActivas;
    final ordenes = MockData.ordenesEnProceso;
    final margen = MockData.margenPromedioPct;

    final ventasAnterior = MockData.ventasMensuales[10].ventas;
    final deltaPct = ventasAnterior > 0
        ? ((ventas - ventasAnterior) / ventasAnterior * 100)
        : 0.0;

    final items = [
      _KpiData(
        label: 'Ventas del mes',
        value: '\$ ${moneyFormat(ventas)} MXN',
        icon: Icons.trending_up_rounded,
        color: t.primary,
        softColor: t.isDark ? t.surface : const Color(0xFFE8F0FC),
        delta:
            '${deltaPct >= 0 ? '+' : ''}${deltaPct.toStringAsFixed(1)} % vs ene',
        deltaPositive: deltaPct >= 0,
      ),
      _KpiData(
        label: 'Cobrado del mes',
        value: '\$ ${moneyFormat(cobrado)} MXN',
        icon: Icons.check_circle_outline_rounded,
        color: t.success,
        softColor: t.successSoft,
        delta: '\$ ${moneyFormat(ventas - cobrado)} por cobrar',
        deltaPositive: true,
      ),
      _KpiData(
        label: 'Saldo vencido',
        value: '\$ ${moneyFormat(vencido)} MXN',
        icon: Icons.warning_amber_rounded,
        color: t.error,
        softColor: t.errorSoft,
        delta:
            '${MockData.facturas.where((f) => f.estatus == "vencida").length} facturas vencidas',
        deltaPositive: false,
      ),
      _KpiData(
        label: 'Cotizaciones activas',
        value: cots.toString(),
        icon: Icons.description_outlined,
        color: t.warning,
        softColor: t.warningSoft,
        delta: 'borrador + enviadas + aprobadas',
        deltaPositive: true,
      ),
      _KpiData(
        label: 'Ordenes en proceso',
        value: ordenes.toString(),
        icon: Icons.sync_rounded,
        color: t.info,
        softColor: t.infoSoft,
        delta: 'pendientes + en proceso',
        deltaPositive: true,
      ),
      _KpiData(
        label: 'Margen bruto prom.',
        value: '${margen.toStringAsFixed(1)} %',
        icon: Icons.percent_rounded,
        color: t.indigo,
        softColor: t.indigoSoft,
        delta: 'sobre productos activos',
        deltaPositive: true,
      ),
    ];

    final cols = wide ? 3 : 2;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: wide ? 2.9 : 1.6,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => _KpiCard(data: items[i], t: t)
          .animate(delay: Duration(milliseconds: i * 80))
          .fadeIn(duration: 400.ms, curve: Curves.easeOut)
          .slideY(begin: 0.15, end: 0, duration: 350.ms, curve: Curves.easeOut),
    );
  }
}

class _KpiData {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color softColor;
  final String delta;
  final bool deltaPositive;
  const _KpiData({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.softColor,
    required this.delta,
    required this.deltaPositive,
  });
}

class _KpiCard extends StatelessWidget {
  final _KpiData data;
  final AppThemeData t;
  const _KpiCard({required this.data, required this.t});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: data.softColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(data.icon, color: data.color, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  data.label,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: t.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            data.value,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: t.textPrimary,
              height: 1.2,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            data.delta,
            style: TextStyle(
              fontSize: 10.5,
              color: data.deltaPositive ? t.textSecondary : t.error,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ─── Gráfica línea: ventas vs cobrado ────────────────────────────────────────

class _LineChartCard extends StatelessWidget {
  final AppThemeData t;
  const _LineChartCard({required this.t});

  @override
  Widget build(BuildContext context) {
    final data = MockData.ventasMensuales;

    return _ChartContainer(
      t: t,
      title: 'Ventas vs Cobrado — últimos 12 meses',
      height: 340,
      child: SfCartesianChart(
        backgroundColor: Colors.transparent,
        plotAreaBorderWidth: 0,
        primaryXAxis: const CategoryAxis(
          labelStyle: TextStyle(fontSize: 10),
          majorGridLines: MajorGridLines(width: 0),
          majorTickLines: MajorTickLines(width: 0),
        ),
        primaryYAxis: NumericAxis(
          numberFormat: _compactFmt,
          labelStyle: TextStyle(color: t.textSecondary, fontSize: 10),
          axisLine: const AxisLine(width: 0),
          majorGridLines: MajorGridLines(
            color: t.border,
            width: 1,
            dashArray: const <double>[4, 4],
          ),
          majorTickLines: const MajorTickLines(width: 0),
        ),
        legend: const Legend(
          isVisible: true,
          position: LegendPosition.top,
          alignment: ChartAlignment.near,
          textStyle: TextStyle(fontSize: 11),
          overflowMode: LegendItemOverflowMode.wrap,
        ),
        tooltipBehavior: TooltipBehavior(enable: true),
        series: <CartesianSeries>[
          LineSeries<PuntoMensual, String>(
            name: 'Ventas',
            animationDuration: 0,
            dataSource: data,
            xValueMapper: (pm, _) => pm.mes,
            yValueMapper: (pm, _) => pm.ventas,
            color: t.primary,
            width: 2.5,
            markerSettings: MarkerSettings(
              isVisible: true,
              shape: DataMarkerType.circle,
              width: 5,
              height: 5,
              color: t.primary,
              borderColor: t.surface,
              borderWidth: 1.5,
            ),
          ),
          LineSeries<PuntoMensual, String>(
            name: 'Cobrado',
            animationDuration: 0,
            dataSource: data,
            xValueMapper: (pm, _) => pm.mes,
            yValueMapper: (pm, _) => pm.cobrado,
            color: t.success,
            width: 2.5,
            dashArray: const <double>[6, 3],
            markerSettings: MarkerSettings(
              isVisible: true,
              shape: DataMarkerType.circle,
              width: 5,
              height: 5,
              color: t.success,
              borderColor: t.surface,
              borderWidth: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

final _compactFmt = NumberFormat.compact(locale: 'es_MX');

// ─── Donut: facturas por estatus ──────────────────────────────────────────────

class _DonutCard extends StatelessWidget {
  final AppThemeData t;
  const _DonutCard({required this.t});

  @override
  Widget build(BuildContext context) {
    final facturas = MockData.facturas;
    final counts = <String, int>{};
    for (final f in facturas) {
      counts[f.estatus] = (counts[f.estatus] ?? 0) + 1;
    }

    Color colorFor(String est) => switch (est) {
          'emitida' => t.info,
          'parcial' => t.warning,
          'pagada' => t.success,
          'vencida' => t.error,
          'cancelada' => t.neutral,
          _ => t.neutral,
        };

    final donutData = counts.entries
        .map((e) => _Slice(
              label: e.key[0].toUpperCase() + e.key.substring(1),
              value: e.value.toDouble(),
              color: colorFor(e.key),
            ))
        .toList();

    return _ChartContainer(
      t: t,
      title: 'Facturas por estatus',
      height: 310,
      child: SfCircularChart(
        backgroundColor: Colors.transparent,
        legend: const Legend(
          isVisible: true,
          position: LegendPosition.bottom,
          textStyle: TextStyle(fontSize: 10.5),
          overflowMode: LegendItemOverflowMode.wrap,
        ),
        tooltipBehavior: TooltipBehavior(enable: true),
        series: <CircularSeries>[
          DoughnutSeries<_Slice, String>(
            animationDuration: 0,
            dataSource: donutData,
            xValueMapper: (d, _) => d.label,
            yValueMapper: (d, _) => d.value,
            pointColorMapper: (d, _) => d.color,
            innerRadius: '55%',
            dataLabelSettings: const DataLabelSettings(
              isVisible: true,
              labelPosition: ChartDataLabelPosition.outside,
            ),
          ),
        ],
      ),
    );
  }
}

class _Slice {
  final String label;
  final double value;
  final Color color;
  const _Slice({required this.label, required this.value, required this.color});
}

// ─── Barras: vendedores ───────────────────────────────────────────────────────

class _VendedoresBar extends StatelessWidget {
  final AppThemeData t;
  const _VendedoresBar({required this.t});

  @override
  Widget build(BuildContext context) {
    final data = MockData.ventasPorVendedor;

    return _ChartContainer(
      t: t,
      title: 'Ventas por vendedor — febrero 2026',
      height: 320,
      child: SfCartesianChart(
        backgroundColor: Colors.transparent,
        plotAreaBorderWidth: 0,
        primaryXAxis: const CategoryAxis(
          labelStyle: TextStyle(fontSize: 10),
          majorGridLines: MajorGridLines(width: 0),
          majorTickLines: MajorTickLines(width: 0),
        ),
        primaryYAxis: NumericAxis(
          numberFormat: _compactFmt,
          labelStyle: TextStyle(color: t.textSecondary, fontSize: 10),
          axisLine: const AxisLine(width: 0),
          majorGridLines: MajorGridLines(
            color: t.border,
            width: 1,
            dashArray: const <double>[4, 4],
          ),
          majorTickLines: const MajorTickLines(width: 0),
        ),
        tooltipBehavior: TooltipBehavior(enable: true),
        legend: const Legend(
          isVisible: true,
          position: LegendPosition.top,
          alignment: ChartAlignment.near,
          textStyle: TextStyle(fontSize: 11),
        ),
        series: <CartesianSeries>[
          ColumnSeries<Map<String, dynamic>, String>(
            name: 'Ventas',
            animationDuration: 0,
            dataSource: data,
            xValueMapper: (d, _) => d['nombre'] as String,
            yValueMapper: (d, _) => d['ventas'] as double,
            color: t.primary,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
          LineSeries<Map<String, dynamic>, String>(
            name: 'Meta',
            animationDuration: 0,
            dataSource: data,
            xValueMapper: (d, _) => d['nombre'] as String,
            yValueMapper: (d, _) => (d['meta'] as num).toDouble(),
            color: t.warning,
            width: 1.8,
            dashArray: const <double>[5, 3],
            markerSettings: MarkerSettings(
              isVisible: true,
              shape: DataMarkerType.diamond,
              width: 5,
              height: 5,
              color: t.warning,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Panel de alertas ─────────────────────────────────────────────────────────

class _AlertasPanel extends StatelessWidget {
  final AppThemeData t;
  const _AlertasPanel({required this.t});

  @override
  Widget build(BuildContext context) {
    final hoy = DateTime(2026, 2, 18);

    final facturasVencidas =
        MockData.facturas.where((f) => f.estatus == 'vencida').toList();

    final cotsProximas = MockData.cotizaciones.where((c) {
      if (c.estatus != 'enviada' && c.estatus != 'aprobada') return false;
      final diff = c.fechaVigencia.difference(hoy).inDays;
      return diff >= 0 && diff <= 10;
    }).toList();

    final ovSinEnvio = MockData.ordenesVenta.where((o) {
      return (o.estatus == 'en_proceso' || o.estatus == 'pendiente') &&
          o.estatusEnvio == 'pendiente';
    }).toList();

    final hasAlerts = facturasVencidas.isNotEmpty ||
        cotsProximas.isNotEmpty ||
        ovSinEnvio.isNotEmpty;

    if (!hasAlerts) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Alertas', style: AppTheme.h2(t)),
        const SizedBox(height: 12),
        if (facturasVencidas.isNotEmpty) ...[
          _AlertSection(
            t: t,
            titulo: 'Facturas vencidas (${facturasVencidas.length})',
            color: t.error,
            icon: Icons.warning_amber_rounded,
            items: facturasVencidas.map((f) {
              final cliente = MockData.clienteById(f.clienteId);
              final dias = hoy.difference(f.fechaVencimiento).inDays;
              return _AlertItem(
                titulo: f.id,
                subtitulo: cliente?.razonSocial ?? f.clienteId,
                detalle:
                    '\$ ${moneyFormat(f.saldoPendiente)} MXN  \u2022  $dias días vencida',
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
        ],
        if (cotsProximas.isNotEmpty) ...[
          _AlertSection(
            t: t,
            titulo: 'Cotizaciones próximas a vencer (${cotsProximas.length})',
            color: t.warning,
            icon: Icons.access_time_rounded,
            items: cotsProximas.map((c) {
              final cliente = MockData.clienteById(c.clienteId);
              final dias = c.fechaVigencia.difference(hoy).inDays;
              return _AlertItem(
                titulo: c.id,
                subtitulo: cliente?.razonSocial ?? c.clienteId,
                detalle:
                    'Vence en $dias días  \u2022  \$ ${moneyFormat(c.total)} MXN',
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
        ],
        if (ovSinEnvio.isNotEmpty)
          _AlertSection(
            t: t,
            titulo: 'Órdenes sin envío programado (${ovSinEnvio.length})',
            color: t.info,
            icon: Icons.local_shipping_outlined,
            items: ovSinEnvio.map((o) {
              final cliente = MockData.clienteById(o.clienteId);
              final dias = o.fechaEntregaCompromiso.difference(hoy).inDays;
              return _AlertItem(
                titulo: o.id,
                subtitulo: cliente?.razonSocial ?? o.clienteId,
                detalle: dias >= 0
                    ? 'Entrega en $dias días'
                    : 'Entrega vencida hace ${-dias} días',
              );
            }).toList(),
          ),
      ],
    );
  }
}

class _AlertItem {
  final String titulo;
  final String subtitulo;
  final String detalle;
  const _AlertItem({
    required this.titulo,
    required this.subtitulo,
    required this.detalle,
  });
}

class _AlertSection extends StatelessWidget {
  final AppThemeData t;
  final String titulo;
  final Color color;
  final IconData icon;
  final List<_AlertItem> items;
  const _AlertSection({
    required this.t,
    required this.titulo,
    required this.color,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.08),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(11)),
              border: Border(
                  bottom: BorderSide(color: color.withValues(alpha: 0.2))),
            ),
            child: Row(
              children: [
                Icon(icon, color: color, size: 16),
                const SizedBox(width: 8),
                Text(
                  titulo,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          ...items.map((item) => _AlertRow(item: item, t: t, color: color)),
        ],
      ),
    );
  }
}

class _AlertRow extends StatelessWidget {
  final _AlertItem item;
  final AppThemeData t;
  final Color color;
  const _AlertRow({required this.item, required this.t, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.border, width: 0.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 32,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.titulo,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                        color: t.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item.subtitulo,
                        style: TextStyle(fontSize: 12, color: t.textSecondary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.detalle,
                  style: TextStyle(fontSize: 11, color: t.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Contenedor genérico de gráfica ──────────────────────────────────────────

class _ChartContainer extends StatelessWidget {
  final AppThemeData t;
  final String title;
  final double height;
  final Widget child;
  const _ChartContainer({
    required this.t,
    required this.title,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Text(title, style: AppTheme.h2(t)),
          ),
          SizedBox(
            height: height,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
