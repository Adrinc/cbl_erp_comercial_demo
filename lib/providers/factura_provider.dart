// lib/providers/factura_provider.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';

class FacturaProvider extends ChangeNotifier {
  // ─── Estado ──────────────────────────────────────────────────────────────────
  String _filtroEstatus = 'todos';
  String get filtroEstatus => _filtroEstatus;

  List<Factura> _todas = [];
  List<PlutoRow> rows = [];

  // ─── KPIs del resumen ────────────────────────────────────────────────────────
  double get totalFacturado =>
      _todas.where((f) => f.estatus != 'cancelada').fold(0.0, (s, f) => s + f.total);

  double get totalSaldoPendiente =>
      _todas.where((f) => f.estatus != 'cancelada' && f.estatus != 'pagada')
          .fold(0.0, (s, f) => s + f.saldoPendiente);

  double get totalCobrado => totalFacturado - totalSaldoPendiente;

  // ─── Init ─────────────────────────────────────────────────────────────────────
  void initialize() {
    _todas = List.from(MockData.facturas);
    _buildRows();
    notifyListeners();
  }

  // ─── Filtro ───────────────────────────────────────────────────────────────────
  void setFiltro(String estatus) {
    _filtroEstatus = estatus;
    _buildRows();
    notifyListeners();
  }

  // ─── Build rows ───────────────────────────────────────────────────────────────
  void _buildRows() {
    final filtradas = _filtroEstatus == 'todos'
        ? _todas
        : _todas.where((f) => f.estatus == _filtroEstatus).toList();

    rows = filtradas.map((f) {
      final cliente = MockData.clienteById(f.clienteId);
      return PlutoRow(cells: {
        'id':          PlutoCell(value: f.id),
        'uuid':        PlutoCell(value: f.uuid ?? '—'),
        'cliente':     PlutoCell(value: cliente?.razonSocial ?? f.clienteId),
        'ov':          PlutoCell(value: f.ordenVentaId),
        'fecha':       PlutoCell(value: _fmt(f.fecha)),
        'vencimiento': PlutoCell(value: _fmt(f.fechaVencimiento)),
        'total':       PlutoCell(value: f.total),
        'saldo':       PlutoCell(value: f.saldoPendiente),
        'estatus':     PlutoCell(value: f.estatus),
        '_obj':        PlutoCell(value: f),
      });
    }).toList();
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2,'0')}/${d.month.toString().padLeft(2,'0')}/${d.year}';
}
