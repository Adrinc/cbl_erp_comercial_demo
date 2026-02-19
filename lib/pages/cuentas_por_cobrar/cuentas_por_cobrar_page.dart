// lib/pages/cuentas_por_cobrar/cuentas_por_cobrar_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nethive_neo/providers/providers.dart';
import 'package:nethive_neo/theme/theme.dart';
import 'package:nethive_neo/functions/money_format.dart';
import 'package:nethive_neo/widgets/mobile_list_card.dart';

class CuentasPorCobrarPage extends StatefulWidget {
  const CuentasPorCobrarPage({super.key});
  @override
  State<CuentasPorCobrarPage> createState() => _CxCPageState();
}

class _CxCPageState extends State<CuentasPorCobrarPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CobroProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width <= 768;
    return Consumer<CobroProvider>(
      builder: (context, prov, _) => ColoredBox(
        color: t.background,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Text('Cuentas por Cobrar', style: AppTheme.h1(t)),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(left: 24),
              child: Text('Antigüedad de saldos — al 18/02/2026',
                  style: TextStyle(fontSize: 12, color: t.textSecondary)),
            ),
            const SizedBox(height: 16),
            // KPI aging buckets
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _agingCards(t, prov),
            ),
            const SizedBox(height: 20),
            // Tabla de clientes
            if (!isMobile)
              Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Text('Detalle por Cliente', style: AppTheme.h2(t)),
              ),
            if (!isMobile) const SizedBox(height: 10),
            Expanded(
              child: isMobile
                  ? _buildMobileCartera(t, prov)
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                      child: _tablaClientes(t, prov),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Mobile cartera list ─────────────────────────────────────────
  Widget _buildMobileCartera(AppThemeData t, CobroProvider prov) {
    if (prov.cartera.isEmpty) {
      return Center(
        child: Text('Sin saldos pendientes',
            style: TextStyle(color: t.textSecondary)),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 4, bottom: 24),
      itemCount: prov.cartera.length,
      itemBuilder: (_, i) {
        final c = prov.cartera[i];
        return MobileInfoCard(
          t: t,
          title: c.razonSocial,
          badge: _semaforo(t, c.semaforo),
          fields: [
            ('Saldo Total', moneyFormat(c.saldoTotal)),
            ('Por Vencer', moneyFormat(c.porVencer)),
            ('Total Vencido', moneyFormat(c.totalVencido)),
            ('< 30 días', moneyFormat(c.vencidoMenos30)),
            ('30-60 días', moneyFormat(c.vencido3060)),
            ('60-90 días', moneyFormat(c.vencido6090)),
            ('> 90 días', moneyFormat(c.vencidoMas90)),
          ],
        );
      },
    );
  }

  // ─── 6 KPI aging cards ────────────────────────────────────────────────────
  Widget _agingCards(AppThemeData t, CobroProvider prov) {
    final items = [
      (
        label: 'Total Cartera',
        value: prov.saldoTotal,
        color: t.info,
        icon: Icons.account_balance_wallet_outlined
      ),
      (
        label: 'Por Vencer',
        value: prov.totalPorVencer,
        color: t.success,
        icon: Icons.check_circle_outline
      ),
      (
        label: '< 30 días',
        value: prov.totalMenos30,
        color: t.warning,
        icon: Icons.schedule_outlined
      ),
      (
        label: '30–60 días',
        value: prov.total3060,
        color: t.warning,
        icon: Icons.warning_amber_outlined
      ),
      (
        label: '60–90 días',
        value: prov.total6090,
        color: t.error,
        icon: Icons.error_outline
      ),
      (
        label: '> 90 días',
        value: prov.totalMas90,
        color: t.error,
        icon: Icons.dangerous_outlined
      ),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items
          .map((item) => SizedBox(
                width: 180,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: AppTheme.cardDecoration(t),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Icon(item.icon, color: item.color, size: 18),
                        const SizedBox(width: 6),
                        Text(item.label, style: AppTheme.label(t)),
                      ]),
                      const SizedBox(height: 8),
                      Text(moneyFormat(item.value),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: item.color,
                          )),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }

  // ─── Tabla clientes ────────────────────────────────────────────────────────
  Widget _tablaClientes(AppThemeData t, CobroProvider prov) {
    if (prov.cartera.isEmpty) {
      return Center(
        child: Text('Sin saldos pendientes',
            style: TextStyle(color: t.textSecondary)),
      );
    }
    return Container(
      decoration: AppTheme.tableDecoration(t),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Encabezado
              Container(
                color: t.surface,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(children: [
                  _th(t, 'Cliente', flex: 3),
                  _th(t, 'Saldo Total', flex: 2),
                  _th(t, 'Por Vencer', flex: 2),
                  _th(t, 'Vencido', flex: 2),
                  _th(t, 'Semáforo', flex: 1),
                ]),
              ),
              Divider(height: 1, color: t.border),
              // Filas
              ...prov.cartera.asMap().entries.map((e) {
                final c = e.value;
                final odd = e.key.isEven;
                return Container(
                  color: odd ? t.background : t.surface,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(children: [
                    _td(t, c.razonSocial, flex: 3, bold: true),
                    _tdMoney(t, c.saldoTotal, color: t.textPrimary, flex: 2),
                    _tdMoney(t, c.porVencer, color: t.success, flex: 2),
                    _tdMoney(t, c.totalVencido,
                        color: c.totalVencido > 0 ? t.error : t.textSecondary,
                        flex: 2),
                    Expanded(
                      flex: 1,
                      child: _semaforo(t, c.semaforo),
                    ),
                  ]),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _th(AppThemeData t, String label, {int flex = 1}) => Expanded(
        flex: flex,
        child: Text(label, style: AppTheme.tableHeader(t)),
      );

  Widget _td(AppThemeData t, String val, {int flex = 1, bool bold = false}) =>
      Expanded(
        flex: flex,
        child: Text(val,
            style: TextStyle(
              fontSize: 13,
              color: t.textPrimary,
              fontWeight: bold ? FontWeight.w500 : FontWeight.w400,
            )),
      );

  Widget _tdMoney(AppThemeData t, double val, {Color? color, int flex = 1}) =>
      Expanded(
        flex: flex,
        child: Text(moneyFormat(val),
            style: TextStyle(
                fontSize: 13,
                color: color ?? t.textPrimary,
                fontWeight: FontWeight.w500)),
      );

  Widget _semaforo(AppThemeData t, String estado) {
    final (Color color, String label, IconData icon) = switch (estado) {
      'verde' => (t.success, 'Al corriente', Icons.circle),
      'amber' => (t.warning, 'Vencido <30d', Icons.circle),
      _ => (t.error, 'Alto riesgo', Icons.circle),
    };
    return Row(children: [
      Icon(icon, color: color, size: 10),
      const SizedBox(width: 6),
      Text(label,
          style: TextStyle(
              fontSize: 11, color: color, fontWeight: FontWeight.w600)),
    ]);
  }
}
