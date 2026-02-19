// lib/providers/cotizacion_provider.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';

class CotizacionProvider extends ChangeNotifier {
  // ─── Estado ──────────────────────────────────────────────────────────────────
  String _filtroEstatus = 'todos';
  String get filtroEstatus => _filtroEstatus;

  List<Cotizacion> _todas = [];
  List<PlutoRow> rows = [];

  // ─── KPIs ────────────────────────────────────────────────────────────────────
  int get totalCotizaciones => _todas.length;

  int get totalActivas => _todas
      .where((c) => c.estatus == 'enviada' || c.estatus == 'aprobada')
      .length;

  double get valorTotal => _todas
      .where((c) => c.estatus != 'rechazada' && c.estatus != 'vencida')
      .fold(0.0, (s, c) => s + c.total);

  double get valorAprobado => _todas
      .where((c) => c.estatus == 'aprobada' || c.estatus == 'convertida')
      .fold(0.0, (s, c) => s + c.total);

  // ─── Init ─────────────────────────────────────────────────────────────────────
  void initialize() {
    _todas = List.from(MockData.cotizaciones);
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
        : _todas.where((c) => c.estatus == _filtroEstatus).toList();

    rows = filtradas.map((c) {
      final cliente = MockData.clienteById(c.clienteId);
      final vendedor = MockData.vendedorById(c.vendedorId);
      return PlutoRow(cells: {
        'id': PlutoCell(value: c.id),
        'cliente': PlutoCell(value: cliente?.razonSocial ?? c.clienteId),
        'vendedor': PlutoCell(value: vendedor?.nombre ?? c.vendedorId),
        'fecha': PlutoCell(value: _fmt(c.fecha)),
        'vigencia': PlutoCell(value: _fmt(c.fechaVigencia)),
        'total': PlutoCell(value: c.total),
        'estatus': PlutoCell(value: c.estatus),
        '_obj': PlutoCell(value: c),
      });
    }).toList();
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}
