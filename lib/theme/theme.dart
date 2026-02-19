import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nethive_neo/helpers/globals.dart';

const kThemeModeKey = '__theme_mode__';

// ─── Color token data class ────────────────────────────────────────────────────
class AppThemeData {
  const AppThemeData({
    required this.primary,
    required this.primaryHover,
    required this.primarySoft,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.error,
    required this.errorSoft,
    required this.info,
    required this.infoSoft,
    required this.indigo,
    required this.indigoSoft,
    required this.neutral,
    required this.background,
    required this.surface,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.isDark,
  });

  final Color primary;
  final Color primaryHover;
  final Color primarySoft;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color error;
  final Color errorSoft;
  final Color info;
  final Color infoSoft;
  final Color indigo;
  final Color indigoSoft;
  final Color neutral;
  final Color background;
  final Color surface;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;
  final bool isDark;
}

// ─── AppTheme — acceso a paleta, texto y Material ThemeData ───────────────────
abstract class AppTheme {
  // ── Persistencia del modo oscuro ─────────────────────────────────────────────
  static ThemeMode get themeMode {
    final darkMode = prefs.getBool(kThemeModeKey);
    if (darkMode == null) return ThemeMode.light;
    return darkMode ? ThemeMode.dark : ThemeMode.light;
  }

  static void saveThemeMode(ThemeMode mode) => mode == ThemeMode.system
      ? prefs.remove(kThemeModeKey)
      : prefs.setBool(kThemeModeKey, mode == ThemeMode.dark);

  // ── Paleta modo claro ─────────────────────────────────────────────────────────
  static const AppThemeData light = AppThemeData(
    primary: Color(0xFF1E3A5F),
    primaryHover: Color(0xFF254A75),
    primarySoft: Color(0xFF2C5C8F),
    success: Color(0xFF2D7A4F),
    successSoft: Color(0xFFE8F5EE),
    warning: Color(0xFFB45309),
    warningSoft: Color(0xFFFEF3C7),
    error: Color(0xFFB91C1C),
    errorSoft: Color(0xFFFEE2E2),
    info: Color(0xFF1D4ED8),
    infoSoft: Color(0xFFEFF6FF),
    indigo: Color(0xFF4338CA),
    indigoSoft: Color(0xFFEEF2FF),
    neutral: Color(0xFF64748B),
    background: Color(0xFFF4F6F9),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFE3E8EF),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textDisabled: Color(0xFF94A3B8),
    isDark: false,
  );

  // ── Paleta modo oscuro ────────────────────────────────────────────────────────
  static const AppThemeData dark = AppThemeData(
    primary: Color(0xFF2C5C8F),
    primaryHover: Color(0xFF3A72AD),
    primarySoft: Color(0xFF1E3A5F),
    success: Color(0xFF34D399),
    successSoft: Color(0xFF064E3B),
    warning: Color(0xFFFBBF24),
    warningSoft: Color(0xFF78350F),
    error: Color(0xFFF87171),
    errorSoft: Color(0xFF7F1D1D),
    info: Color(0xFF60A5FA),
    infoSoft: Color(0xFF1B2B42),
    indigo: Color(0xFF818CF8),
    indigoSoft: Color(0xFF312E81),
    neutral: Color(0xFF94A3B8),
    background: Color(0xFF0F1C2E),
    surface: Color(0xFF1B2B42),
    border: Color(0xFF253B56),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    textDisabled: Color(0xFF64748B),
    isDark: true,
  );

  // ── Selector de tema según contexto ──────────────────────────────────────────
  static AppThemeData of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;

  // ── Estilos de texto (Inter) ──────────────────────────────────────────────────
  static TextStyle h1(AppThemeData t) => GoogleFonts.inter(
      fontSize: 22, fontWeight: FontWeight.w700, color: t.textPrimary);

  static TextStyle h2(AppThemeData t) => GoogleFonts.inter(
      fontSize: 18, fontWeight: FontWeight.w600, color: t.textPrimary);

  static TextStyle h3(AppThemeData t) => GoogleFonts.inter(
      fontSize: 15, fontWeight: FontWeight.w600, color: t.textPrimary);

  static TextStyle body(AppThemeData t) => GoogleFonts.inter(
      fontSize: 14, fontWeight: FontWeight.w400, color: t.textPrimary);

  static TextStyle bodySmall(AppThemeData t) => GoogleFonts.inter(
      fontSize: 12, fontWeight: FontWeight.w400, color: t.textSecondary);

  static TextStyle label(AppThemeData t) => GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: t.textSecondary,
      letterSpacing: 0.4);

  static TextStyle caption(AppThemeData t) => GoogleFonts.inter(
      fontSize: 10, fontWeight: FontWeight.w400, color: t.textDisabled);

  static TextStyle kpi(AppThemeData t) => GoogleFonts.inter(
      fontSize: 26, fontWeight: FontWeight.w700, color: t.textPrimary);

  static TextStyle tableData(AppThemeData t) => GoogleFonts.inter(
      fontSize: 13, fontWeight: FontWeight.w400, color: t.textPrimary);

  static TextStyle tableHeader(AppThemeData t) => GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      color: t.textSecondary,
      letterSpacing: 0.3);

  static TextStyle sidebarItem(AppThemeData t) => GoogleFonts.inter(
      fontSize: 13, fontWeight: FontWeight.w500, color: t.textSecondary);

  static TextStyle sidebarGroup(AppThemeData t) => GoogleFonts.inter(
      fontSize: 10,
      fontWeight: FontWeight.w700,
      color: t.textDisabled,
      letterSpacing: 1.0);

  static TextStyle button(AppThemeData t) => GoogleFonts.inter(
      fontSize: 13, fontWeight: FontWeight.w600, color: t.textPrimary);

  static TextStyle badgeText(Color color) => GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 0.3);

  // ── MaterialApp ThemeData ─────────────────────────────────────────────────────
  static ThemeData materialLight() => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF4F6F9),
        fontFamily: GoogleFonts.inter().fontFamily,
        dividerColor: const Color(0xFFE3E8EF),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF1E3A5F),
          secondary: Color(0xFF2D7A4F),
          error: Color(0xFFB91C1C),
          surface: Color(0xFFFFFFFF),
        ),
      );

  static ThemeData materialDark() => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F1C2E),
        fontFamily: GoogleFonts.inter().fontFamily,
        dividerColor: const Color(0xFF253B56),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF2C5C8F),
          secondary: Color(0xFF34D399),
          error: Color(0xFFF87171),
          surface: Color(0xFF1B2B42),
        ),
      );

  // ── Compatibilidad legacy (usado por VisualStateProvider anterior) ────────────
  static AppThemeData get lightTheme => light;
  static AppThemeData get darkTheme => dark;

  // ── Decoración estándar para cards ───────────────────────────────────────────
  static BoxDecoration cardDecoration(AppThemeData t) => BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(t.isDark ? 0.3 : 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );

  // ── Decoración estándar para PlutoGrid container ──────────────────────────────
  static BoxDecoration tableDecoration(AppThemeData t) => BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(t.isDark ? 0.25 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );
}
