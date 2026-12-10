import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Paleta semântica que muda com o tema (claro/escuro).
///
/// Nas telas use `context.pal.card`, `context.pal.brand` etc. em vez de
/// `AppColors.*`, que são as constantes do tema claro. Os valores escuros
/// espelham `[data-theme="dark"]` de `variables.css` do web.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final bool isDark;

  // Superfícies
  final Color page, card, elevated, well, border, borderStrong;
  // Texto
  final Color text, textSecondary, textMuted, textFaint;
  // Marca
  final Color brand, brandDeep, brandPale, onBrand;
  final Color brandTint, brandBorder;
  // Acentos e estados
  final Color gold, clay, info, danger, success, sugarcane;
  final Color dangerTint, dangerBorder, goldTint, goldBorder;
  // Risco (selos/marcadores) e cor do texto sobre eles
  final Color severityLow, severityMedium, severityHigh, severityCritical, onSeverity;
  // Sombra
  final Color ink;

  const AppPalette({
    required this.isDark,
    required this.page,
    required this.card,
    required this.elevated,
    required this.well,
    required this.border,
    required this.borderStrong,
    required this.text,
    required this.textSecondary,
    required this.textMuted,
    required this.textFaint,
    required this.brand,
    required this.brandDeep,
    required this.brandPale,
    required this.onBrand,
    required this.brandTint,
    required this.brandBorder,
    required this.gold,
    required this.clay,
    required this.info,
    required this.danger,
    required this.success,
    required this.sugarcane,
    required this.dangerTint,
    required this.dangerBorder,
    required this.goldTint,
    required this.goldBorder,
    required this.severityLow,
    required this.severityMedium,
    required this.severityHigh,
    required this.severityCritical,
    required this.onSeverity,
    required this.ink,
  });

  static const light = AppPalette(
    isDark: false,
    page: AppColors.bgPrimary,
    card: AppColors.bgCard,
    elevated: AppColors.bgElevated,
    well: AppColors.bgWell,
    border: AppColors.borderSubtle,
    borderStrong: AppColors.borderStrong,
    text: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textMuted: AppColors.textMuted,
    textFaint: AppColors.textFaint,
    brand: AppColors.brandBrown,
    brandDeep: AppColors.brandBrownDeep,
    brandPale: AppColors.brandBrownPale,
    onBrand: Colors.white,
    brandTint: AppColors.brandTint,
    brandBorder: AppColors.brandBorder,
    gold: AppColors.brandGold,
    clay: AppColors.brandClay,
    info: AppColors.info,
    danger: AppColors.danger,
    success: AppColors.success,
    sugarcane: AppColors.cropSugarcane,
    dangerTint: AppColors.dangerTint,
    dangerBorder: AppColors.dangerBorder,
    goldTint: AppColors.goldTint,
    goldBorder: AppColors.goldBorder,
    severityLow: AppColors.severityLow,
    severityMedium: AppColors.severityMedium,
    severityHigh: AppColors.severityHigh,
    severityCritical: AppColors.severityCritical,
    onSeverity: Colors.white,
    ink: AppColors.ink,
  );

  static const dark = AppPalette(
    isDark: true,
    page: AppColors.backgroundDark,
    card: AppColors.cardBgDark,
    elevated: AppColors.bgElevatedDark,
    well: AppColors.bgWellDark,
    border: AppColors.borderSubtleDark,
    borderStrong: AppColors.borderStrongDark,
    text: AppColors.textPrimaryDark,
    textSecondary: AppColors.textSecondaryDark,
    textMuted: AppColors.textMutedDark,
    textFaint: Color(0xFF475569),
    brand: AppColors.brandDark,
    brandDeep: AppColors.brandDarkLight, // texto sobre tinta da marca: verde claro
    brandPale: Color(0xFFA7F3D0),
    onBrand: Color(0xFF0A0E14), // no escuro o web usa texto escuro sobre o verde
    brandTint: Color(0x2910B981), // 16%
    brandBorder: Color(0x4D10B981),
    gold: AppColors.warningDark,
    clay: Color(0xFFE07A5F),
    info: AppColors.infoDark,
    danger: AppColors.dangerDark,
    success: AppColors.successDark,
    sugarcane: Color(0xFF22C55E),
    dangerTint: Color(0x29EF4444), // 16%
    dangerBorder: Color(0x4DEF4444),
    goldTint: Color(0x29F59E0B),
    goldBorder: Color(0x4DF59E0B),
    severityLow: AppColors.successDark,
    severityMedium: AppColors.warningDark,
    severityHigh: Color(0xFFE07A5F),
    severityCritical: AppColors.dangerDark,
    onSeverity: Color(0xFF0A0E14),
    ink: Color(0xFF000000),
  );

  /// Cor do risco conforme a quantidade de espécimes (mesmas faixas de [AppColors.getSeverityColor]).
  Color severityColor(int quantity) {
    if (quantity <= 5) return severityLow;
    if (quantity <= 15) return severityMedium;
    if (quantity <= 30) return severityHigh;
    return severityCritical;
  }

  /// Sombras do tema atual: tingidas de marrom no claro, pretas no escuro.
  List<BoxShadow> get shadowSm => [
        BoxShadow(color: ink.withValues(alpha: isDark ? 0.5 : 0.07), blurRadius: 2, offset: const Offset(0, 1)),
        BoxShadow(color: ink.withValues(alpha: isDark ? 0.4 : 0.05), blurRadius: 6, offset: const Offset(0, 2)),
      ];

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return t < 0.5 ? this : other;
  }
}

extension AppPaletteContext on BuildContext {
  /// Paleta do tema atual (claro ou escuro).
  AppPalette get pal => Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
