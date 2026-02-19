// lib/providers/pago_provider.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';

class PagoProvider extends ChangeNotifier {
  String _filtroForma = 'todos';
  List<Pago> _todos = [];
  List<PlutoRow> rows = [];

  String get filtroForma => _filtroForma;

  double get totalPeriodo =>
      _filtrados().fold(0.0, (s, p) => s + p.monto);

  int get countPeriodo => _filtrados().length;

  List<Pago> _filtrados() => _filtroForma == 'todos'
      ? _todos
      : _todos.where((p) => p.formaPago == _filtroForma).toList();

  void initialize() {
    _todos = List.from(MockData.pagos);
    _buildRows();
    notifyListeners();
  }

  void setFiltro(String forma) {
    _filtroForma = forma;
    _buildRows();
    notifyListeners();
  }

  void _buildRows() {
    rows = _filtrados().map((p) {
      final cliente = MockData.clienteById(p.clienteId);
      return PlutoRow(cells: {
        'id':          PlutoCell(value: p.id),
        'cliente':     PlutoCell(value: cliente?.razonSocial ?? p.clienteId),
        'factura':     PlutoCell(value: p.facturaId),
        'fecha':       PlutoCell(value: _fmt(p.fecha)),
        'monto':       PlutoCell(value: p.monto),
        'forma_pago':  PlutoCell(value: p.formaPago),
        'referencia':  PlutoCell(value: p.referencia),
        '_obj':        PlutoCell(value: p),
      });
    }).toList();
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}
