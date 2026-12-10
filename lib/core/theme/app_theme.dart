import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import 'app_palette.dart';

/// Tema do app, derivado do design system Bicudos (ver `DESIGN.md`).
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => _build(_Palette.light);
  static ThemeData get darkTheme => _build(_Palette.dark);

  static ThemeData _build(_Palette p) {
    final isDark = p.brightness == Brightness.dark;

    final scheme = ColorScheme(
      brightness: p.brightness,
      primary: p.brand,
      onPrimary: p.onBrand,
      primaryContainer: p.brand.withValues(alpha: 0.14),
      onPrimaryContainer: p.brandStrong,
      secondary: p.gold,
      onSecondary: Colors.white,
      secondaryContainer: p.gold.withValues(alpha: 0.14),
      onSecondaryContainer: p.gold,
      tertiary: p.info,
      onTertiary: Colors.white,
      error: p.danger,
      onError: Colors.white,
      errorContainer: p.danger.withValues(alpha: 0.12),
      onErrorContainer: p.danger,
      surface: p.card,
      onSurface: p.text,
      onSurfaceVariant: p.textSecondary,
      surfaceContainerLowest: p.elevated,
      surfaceContainerLow: p.card,
      surfaceContainer: p.card,
      surfaceContainerHigh: p.elevated,
      surfaceContainerHighest: p.well,
      outline: p.borderStrong,
      outlineVariant: p.border,
      shadow: const Color(0xFF3A2414),
      inverseSurface: const Color(0xFF1C1510),
      onInverseSurface: AppColors.textInverse,
      inversePrimary: AppColors.brandBrownPale,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: scheme,
      fontFamily: AppFonts.body,
    );

    // Escala tipográfica: Instrument Sans com títulos levemente apertados.
    final textTheme = base.textTheme
        .apply(fontFamily: AppFonts.body, bodyColor: p.text, displayColor: p.text)
        .copyWith(
          headlineMedium: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: -0.4, height: 1.18),
          headlineSmall: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: -0.3, height: 1.18),
          titleLarge: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: -0.3),
          titleMedium: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: -0.2),
          titleSmall: const TextStyle(fontWeight: FontWeight.w600),
          labelLarge: const TextStyle(fontWeight: FontWeight.w600),
        )
        .apply(fontFamily: AppFonts.body);

    OutlineInputBorder inputBorder(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c, width: w),
        );

    final buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md));
    const buttonText = TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 14.5,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
    );

    return base.copyWith(
      extensions: [isDark ? AppPalette.dark : AppPalette.light],
      textTheme: textTheme,
      scaffoldBackgroundColor: p.page,
      canvasColor: p.page,
      dividerColor: p.border,
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: p.card,
        foregroundColor: p.text,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: p.brand),
        actionsIconTheme: IconThemeData(color: p.brand),
        shape: Border(bottom: BorderSide(color: p.border)),
        systemOverlayStyle: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        titleTextStyle: TextStyle(
          fontFamily: AppFonts.body,
          color: p.text,
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: p.card,
        elevation: 0,
        shadowColor: const Color(0xFF3A2414),
        surfaceTintColor: Colors.transparent,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: p.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.card,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: TextStyle(color: p.textFaint),
        labelStyle: TextStyle(color: p.textSecondary),
        floatingLabelStyle: TextStyle(color: p.brand, fontWeight: FontWeight.w600),
        prefixIconColor: p.textMuted,
        suffixIconColor: p.textMuted,
        border: inputBorder(p.border),
        enabledBorder: inputBorder(p.border),
        focusedBorder: inputBorder(p.brand, 1.6),
        errorBorder: inputBorder(p.danger),
        focusedErrorBorder: inputBorder(p.danger, 1.6),
        disabledBorder: inputBorder(p.border.withValues(alpha: 0.6)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.brand,
          foregroundColor: p.onBrand,
          disabledBackgroundColor: p.border,
          disabledForegroundColor: p.textFaint,
          elevation: 0,
          shadowColor: p.brand,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.brand,
          foregroundColor: p.onBrand,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.text,
          backgroundColor: p.card,
          side: BorderSide(color: p.border),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.brand,
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: p.brand),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: p.brand,
        foregroundColor: p.onBrand,
        elevation: 2,
        highlightElevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        extendedTextStyle: buttonText.copyWith(fontSize: 15),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: p.card,
        selectedColor: p.brand.withValues(alpha: 0.14),
        side: BorderSide(color: p.border),
        labelStyle: TextStyle(color: p.text, fontSize: 12.5, fontWeight: FontWeight.w600),
        secondaryLabelStyle: TextStyle(color: p.brand, fontSize: 12.5, fontWeight: FontWeight.w600),
        checkmarkColor: p.brand,
        shape: const StadiumBorder(),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: p.brand,
        textColor: p.text,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? p.onBrand : p.textMuted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? p.brand : p.well,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? p.brand : p.borderStrong,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: p.brand, linearTrackColor: p.well),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: p.brand,
        selectionColor: p.brand.withValues(alpha: 0.25),
        selectionHandleColor: p.brand,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1C1510),
        contentTextStyle: const TextStyle(
          fontFamily: AppFonts.body,
          color: AppColors.textInverse,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: AppColors.brandBrownPale,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.elevated,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shadowColor: const Color(0xFF3A2414),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: BorderSide(color: p.border),
        ),
        titleTextStyle: TextStyle(
          fontFamily: AppFonts.body,
          color: p.text,
          fontSize: 19,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.elevated,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: p.borderStrong,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: p.elevated,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: p.border),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: p.onBrand,
        unselectedLabelColor: p.textSecondary,
        dividerColor: Colors.transparent,
        labelStyle: const TextStyle(fontFamily: AppFonts.body, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontFamily: AppFonts.body, fontWeight: FontWeight.w500),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: p.elevated,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
      ),
    );
  }

  /// Estilo para números, coordenadas e métricas (JetBrains Mono tabular).
  static TextStyle mono({
    double size = 13,
    FontWeight weight = FontWeight.w500,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: AppFonts.mono,
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: -0.2,
      fontFeatures: const [FontFeature.tabularFigures(), FontFeature.slashedZero()],
    );
  }

  /// Rótulo de seção em caixa alta, a "assinatura" do design system.
  static TextStyle eyebrow({Color? color}) {
    return TextStyle(
      fontFamily: AppFonts.mono,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 1.1,
      color: color ?? AppColors.textMuted,
    );
  }
}

class _Palette {
  final Brightness brightness;
  final Color page, card, elevated, well, border, borderStrong;
  final Color text, textSecondary, textMuted, textFaint;
  final Color brand, brandStrong, onBrand, gold, info, danger;

  const _Palette({
    required this.brightness,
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
    required this.brandStrong,
    required this.onBrand,
    required this.gold,
    required this.info,
    required this.danger,
  });

  static const light = _Palette(
    brightness: Brightness.light,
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
    brandStrong: AppColors.brandBrownDeep,
    onBrand: Colors.white,
    gold: AppColors.brandGold,
    info: AppColors.info,
    danger: AppColors.danger,
  );

  static const dark = _Palette(
    brightness: Brightness.dark,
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
    brandStrong: AppColors.brandDarkLight,
    onBrand: Color(0xFF0A0E14), // no escuro o web usa texto escuro sobre o verde
    gold: AppColors.warningDark,
    info: AppColors.infoDark,
    danger: AppColors.dangerDark,
  );
}
