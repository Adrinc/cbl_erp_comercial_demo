import 'package:flutter/material.dart';
import 'package:nethive_neo/theme/theme.dart';

class FacturasPage extends StatelessWidget {
  const FacturasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    return Scaffold(
      backgroundColor: t.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.receipt_outlined, size: 64, color: t.primary.withOpacity(0.4)),
            const SizedBox(height: 20),
            Text('Facturas', style: AppTheme.h1(t)),
            const SizedBox(height: 8),
            Text('Módulo Financiero', style: AppTheme.label(t).copyWith(color: t.textSecondary)),
          ],
        ),
      ),
    );
  }
}
