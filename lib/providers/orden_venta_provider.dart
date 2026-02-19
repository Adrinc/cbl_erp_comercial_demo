// lib/providers/orden_venta_provider.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';

class OrdenVentaProvider extends ChangeNotifier {
  // ─── Estado ──────────────────────────────────────────────────────────────────
  String _filtroEstatus = 'todos';
  String get filtroEstatus => _filtroEstatus;

  List<OrdenVenta> _todas = [];
  List<PlutoRow> rows = [];

  // ─── KPIs ────────────────────────────────────────────────────────────────────
  int get totalOrdenes => _todas.length;

  int get enProceso => _todas
      .where((o) =>
          o.estatus == 'pendiente' ||
          o.estatus == 'en_proceso' ||
          o.estatus == 'parcial')
      .length;

  int get completadas => _todas.where((o) => o.estatus == 'completada').length;

  double get valorTotal => _todas
      .where((o) => o.estatus != 'cancelada')
      .fold(0.0, (s, o) => s + o.total);

  double get valorEnProceso => _todas
      .where((o) =>
          o.estatus == 'pendiente' ||
          o.estatus == 'en_proceso' ||
          o.estatus == 'parcial')
      .fold(0.0, (s, o) => s + o.total);

  // ─── Init ─────────────────────────────────────────────────────────────────────
  void initialize() {
    _todas = List.from(MockData.ordenesVenta);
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
        : _todas.where((o) => o.estatus == _filtroEstatus).toList();

    rows = filtradas.map((o) {
      final cliente = MockData.clienteById(o.clienteId);
      final vendedor = MockData.vendedorById(o.vendedorId);
      return PlutoRow(cells: {
        'id': PlutoCell(value: o.id),
        'cot': PlutoCell(value: o.cotizacionId ?? '—'),
        'cliente': PlutoCell(value: cliente?.razonSocial ?? o.clienteId),
        'vendedor': PlutoCell(value: vendedor?.nombre ?? o.vendedorId),
        'fecha': PlutoCell(value: _fmt(o.fecha)),
        'entrega': PlutoCell(value: _fmt(o.fechaEntregaCompromiso)),
        'total': PlutoCell(value: o.total),
        'estatus': PlutoCell(value: o.estatus),
        'est_envio': PlutoCell(value: o.estatusEnvio),
        '_obj': PlutoCell(value: o),
      });
    }).toList();
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}
