// lib/providers/inventario_provider.dart
import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:nethive_neo/data/mock_data.dart';
import 'package:nethive_neo/models/models.dart';

class InventarioProvider extends ChangeNotifier {
  String _filtroCategoria = 'todos';
  String _filtroEstatus   = 'todos';
  List<Producto> _todos   = [];
  List<PlutoRow> rows     = [];

  String get filtroCategoria => _filtroCategoria;
  String get filtroEstatus   => _filtroEstatus;

  // ─── KPIs ────────────────────────────────────────────────────────────────────
  int get totalSKUs => _todos.length;

  double get valorInventario => _todos.fold(0.0,
      (s, p) => s + p.costo * p.stockDisponible);

  int get productosBajoStock =>
      _todos.where((p) => p.stockReal <= 20 && p.estatus == 'activo').length;

  // Categorías disponibles para chips
  List<String> get categorias {
    final cats = _todos.map((p) => p.categoria).toSet().toList()..sort();
    return cats;
  }

  void initialize() {
    _todos = List.from(MockData.productos);
    _buildRows();
    notifyListeners();
  }

  void setCategoria(String cat) {
    _filtroCategoria = cat;
    _buildRows();
    notifyListeners();
  }

  void setEstatus(String est) {
    _filtroEstatus = est;
    _buildRows();
    notifyListeners();
  }

  List<Producto> _filtrados() {
    return _todos.where((p) {
      final catOk = _filtroCategoria == 'todos' || p.categoria == _filtroCategoria;
      final estOk = _filtroEstatus   == 'todos' || p.estatus    == _filtroEstatus;
      return catOk && estOk;
    }).toList();
  }

  void _buildRows() {
    rows = _filtrados().map((p) => PlutoRow(cells: {
      'clave':       PlutoCell(value: p.clave),
      'descripcion': PlutoCell(value: p.descripcion),
      'categoria':   PlutoCell(value: p.categoria),
      'unidad':      PlutoCell(value: p.unidad),
      'stock':       PlutoCell(value: p.stockDisponible),
      'reservado':   PlutoCell(value: p.stockReservado),
      'disponible':  PlutoCell(value: p.stockReal),
      'precio':      PlutoCell(value: p.precioLista),
      'costo':       PlutoCell(value: p.costo),
      'margen':      PlutoCell(value: p.margenPct),
      'estatus':     PlutoCell(value: p.estatus),
      '_obj':        PlutoCell(value: p),
    })).toList();
  }
}
