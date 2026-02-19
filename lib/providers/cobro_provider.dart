// lib/providers/cobro_provider.dart
import 'package:flutter/material.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';

// ─── Fila de cliente en cartera ───────────────────────────────────────────────
class CarteraCliente {
  final String clienteId;
  final String razonSocial;
  final double saldoTotal;
  final double vencidoMenos30;
  final double vencido3060;
  final double vencido6090;
  final double vencidoMas90;
  final double porVencer; // no vencido pero pendiente

  const CarteraCliente({
    required this.clienteId,
    required this.razonSocial,
    required this.saldoTotal,
    required this.vencidoMenos30,
    required this.vencido3060,
    required this.vencido6090,
    required this.vencidoMas90,
    required this.porVencer,
  });

  double get totalVencido => vencidoMenos30 + vencido3060 + vencido6090 + vencidoMas90;

  /// Verde: sin vencido. Amber: vencido < 30d. Rojo: vencido > 30d.
  String get semaforo {
    if (totalVencido == 0) return 'verde';
    if (vencido3060 > 0 || vencido6090 > 0 || vencidoMas90 > 0) return 'rojo';
    return 'amber';
  }
}

class CobroProvider extends ChangeNotifier {
  static final _hoy = DateTime(2026, 2, 18);

  List<CarteraCliente> cartera = [];

  // ─── KPI buckets ─────────────────────────────────────────────────────────────
  double get saldoTotal =>
      cartera.fold(0.0, (s, c) => s + c.saldoTotal);

  double get totalMenos30 =>
      cartera.fold(0.0, (s, c) => s + c.vencidoMenos30);

  double get total3060 =>
      cartera.fold(0.0, (s, c) => s + c.vencido3060);

  double get total6090 =>
      cartera.fold(0.0, (s, c) => s + c.vencido6090);

  double get totalMas90 =>
      cartera.fold(0.0, (s, c) => s + c.vencidoMas90);

  double get totalPorVencer =>
      cartera.fold(0.0, (s, c) => s + c.porVencer);

  // ─── Init ─────────────────────────────────────────────────────────────────────
  void initialize() {
    final pendientes = MockData.facturas
        .where((f) => f.saldoPendiente > 0 && f.estatus != 'cancelada')
        .toList();

    // Agrupar por cliente
    final Map<String, List<Factura>> porCliente = {};
    for (final f in pendientes) {
      porCliente.putIfAbsent(f.clienteId, () => []).add(f);
    }

    cartera = porCliente.entries.map((e) {
      final cliente = MockData.clienteById(e.key);
      double m30 = 0, m3060 = 0, m6090 = 0, mas90 = 0, porVencer = 0;

      for (final f in e.value) {
        final dias = _hoy.difference(f.fechaVencimiento).inDays;
        if (dias <= 0) {
          porVencer += f.saldoPendiente;
        } else if (dias <= 30) {
          m30 += f.saldoPendiente;
        } else if (dias <= 60) {
          m3060 += f.saldoPendiente;
        } else if (dias <= 90) {
          m6090 += f.saldoPendiente;
        } else {
          mas90 += f.saldoPendiente;
        }
      }

      return CarteraCliente(
        clienteId: e.key,
        razonSocial: cliente?.razonSocial ?? e.key,
        saldoTotal: e.value.fold(0.0, (s, f) => s + f.saldoPendiente),
        vencidoMenos30: m30,
        vencido3060: m3060,
        vencido6090: m6090,
        vencidoMas90: mas90,
        porVencer: porVencer,
      );
    }).toList()
      ..sort((a, b) => b.saldoTotal.compareTo(a.saldoTotal));

    notifyListeners();
  }
}
