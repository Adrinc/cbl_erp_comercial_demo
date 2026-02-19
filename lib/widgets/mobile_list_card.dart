// lib/widgets/mobile_list_card.dart
// Tarjeta reutilizable para sustituir filas de PlutoGrid en mobile (≤ 768px).
import 'package:flutter/material.dart';
import 'package:nethive_neo/theme/theme.dart';

/// {@template mobile_info_card}
/// Card genérica que muestra un título, badges opcionales y pares label/valor.
///
/// Uso típico en páginas con PlutoGrid:
/// ```dart
/// final isMobile = MediaQuery.sizeOf(context).width <= mobileSize;
/// isMobile ? _mobileList(t) : PlutoGrid(...)
/// ```
/// {@endtemplate}
class MobileInfoCard extends StatelessWidget {
  const MobileInfoCard({
    super.key,
    required this.t,
    required this.title,
    required this.fields,
    this.subtitle,
    this.badge,
    this.badge2,
    this.onTap,
    this.imageWidget,
  });

  final AppThemeData t;

  /// Texto principal de la tarjeta (folio, nombre, etc.)
  final String title;

  /// Texto secundario bajo el título (cliente, módulo, etc.)
  final String? subtitle;

  /// Badge de estatus principal
  final Widget? badge;

  /// Badge secundario opcional (ej. estatus envío)
  final Widget? badge2;

  /// Pares (label, valor) mostrados en filas de clave → valor
  final List<(String, String)> fields;

  /// Callback opcional al tocar la card
  final VoidCallback? onTap;

  /// Widget de imagen opcional (companyCircle / avatarCircle) mostrado junto al título.
  final Widget? imageWidget;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: t.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Fila imagen + título + badges ──────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (imageWidget != null) ...[
                    imageWidget!,
                    const SizedBox(width: 9)
                  ],
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: t.textPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (badge != null) ...[const SizedBox(width: 4), badge!],
                  if (badge2 != null) ...[const SizedBox(width: 6), badge2!],
                ],
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 3),
                Text(
                  subtitle!,
                  style: TextStyle(fontSize: 11.5, color: t.textSecondary),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              if (fields.isNotEmpty) ...[
                const SizedBox(height: 8),
                Divider(height: 1, color: t.border),
                const SizedBox(height: 8),
                ...fields.map(
                  (f) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 108,
                          child: Text(
                            f.$1,
                            style: TextStyle(
                              fontSize: 11,
                              color: t.textSecondary,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            f.$2,
                            style: TextStyle(
                              fontSize: 12,
                              color: t.textPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
