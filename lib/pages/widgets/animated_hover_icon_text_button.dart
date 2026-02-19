// lib/pages/widgets/animated_hover_icon_text_button.dart
// Componente reimplementado para ERP Gestión Comercial
import 'package:flutter/material.dart';
import 'package:nethive_neo/theme/theme.dart';

class AnimatedHoverIconTextButton extends StatefulWidget {
  const AnimatedHoverIconTextButton({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.onTap,
    required this.icon,
    required this.text,
    this.tooltip,
    this.size = 45,
    this.enable = true,
  });

  final Color primaryColor;
  final Color secondaryColor;
  final VoidCallback onTap;
  final IconData icon;
  final String text;
  final String? tooltip;
  final double size;
  final bool enable;

  @override
  State<AnimatedHoverIconTextButton> createState() => _AnimatedHoverIconTextButtonState();
}

class _AnimatedHoverIconTextButtonState extends State<AnimatedHoverIconTextButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final color = _hovered ? widget.secondaryColor : widget.primaryColor;
    final bg = _hovered ? widget.primaryColor : widget.secondaryColor;
    final effective = widget.enable ? color : t.textDisabled;
    final effectiveBg = widget.enable ? bg : t.surface;

    return MouseRegion(
      cursor: widget.enable ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) { if (widget.enable) setState(() => _hovered = true); },
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.enable ? widget.onTap : null,
        child: Tooltip(
          message: widget.tooltip ?? '',
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            height: widget.size,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: effectiveBg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: effective.withAlpha(80)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, color: effective, size: 18),
                const SizedBox(width: 8),
                Text(widget.text, style: AppTheme.label(t).copyWith(color: effective)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
