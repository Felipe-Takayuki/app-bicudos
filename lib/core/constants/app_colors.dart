import 'package:flutter/material.dart';

/// Tokens do design system Bicudos.
///
/// Espelham `src/styles/variables.css` do projeto web (Bicudos): paleta
/// "Areia Tostada & Terracota Agronômica" no claro e "Ardósia Tecnológica &
/// Verde Selva" no escuro. Mantenha os dois projetos em sincronia: se um valor
/// mudar lá, mude aqui.
///
/// Os nomes antigos (`primary`, `severityLow`, `cardBg`...) continuam
/// existindo para não quebrar as telas e os testes; apontam para a nova paleta.
class AppColors {
  AppColors._();

  // ---- Superfícies: Areia Tostada --------------------------------------
  // A página é o tom areia médio; os cartões são MAIS CLAROS que a página.
  // A profundidade vem da diferença de luz, não de sombras pesadas.
  static const Color bgPrimary = Color(0xFFE9DFCE);
  static const Color bgSecondary = Color(0xFFE1D5C0);
  static const Color bgTertiary = Color(0xFFD7C8AF);
  static const Color bgWell = Color(0xFFDDD0B9); // rebaixada: gráficos, listas
  static const Color bgCard = Color(0xFFF7F2E8);
  static const Color bgCardHover = Color(0xFFFCF8F1);
  static const Color bgElevated = Color(0xFFFDFBF6); // diálogos, login

  static const Color borderSubtle = Color(0xFFD6C8B0);
  static const Color borderStrong = Color(0xFFBEAA8C);

  static const Color textPrimary = Color(0xFF2A1D13);
  static const Color textSecondary = Color(0xFF6A5744);
  static const Color textMuted = Color(0xFF7C6852);
  static const Color textFaint = Color(0xFFA3927C);
  static const Color textInverse = Color(0xFFFBF7F0);

  // ---- Marca: Terracota Agronômica -------------------------------------
  static const Color brandBrown = Color(0xFF8A4A24);
  static const Color brandBrownHover = Color(0xFF733B1A);
  static const Color brandBrownDeep = Color(0xFF5A2D12);
  static const Color brandBrownLight = Color(0xFFA9663C);
  static const Color brandBrownPale = Color(0xFFC79770);
  static const Color brandSand = Color(0xFFE3D4BC);
  static const Color brandSandLight = Color(0xFFEFE5D3);
  static const Color brandGold = Color(0xFFA9711B);
  static const Color brandClay = Color(0xFF9C5A32);

  // ---- Acentos agronômicos e alertas -----------------------------------
  static const Color cropSugarcane = Color(0xFF3F6B2B);
  static const Color cropCotton = Color(0xFF1F6C8C);
  static const Color info = Color(0xFF1F6C8C); // "pluvio-blue"
  static const Color danger = Color(0xFFA83232);
  static const Color warning = Color(0xFFA9711B);
  static const Color success = Color(0xFF3F6B2B);

  /// Tintas e bordas prontas (constantes), úteis em contextos `const`.
  static const Color ink = Color(0xFF3A2414); // cor base das sombras
  static const Color brandTint = Color(0x178A4A24); // 9%
  static const Color brandBorder = Color(0x4D8A4A24); // 30%
  static const Color dangerTint = Color(0x1FA83232); // 12%
  static const Color dangerBorder = Color(0x4DA83232); // 30%
  static const Color goldTint = Color(0x1FA9711B); // 12%
  static const Color goldBorder = Color(0x4DA9711B); // 30%

  /// Tinta de fundo para selos/avisos: a cor com 9–14% de opacidade.
  static Color tint(Color c, [double opacity = 0.12]) => c.withValues(alpha: opacity);

  // ---- Compatibilidade com os nomes antigos ----------------------------
  static const Color primary = brandBrown;
  static const Color primaryLight = brandBrownLight;
  static const Color primaryDark = brandBrownDeep;
  static const Color accent = brandGold;

  /// Faixas de risco (iguais às do web): Baixo, Moderado, Alto, Crítico.
  static const Color severityLow = success;
  static const Color severityMedium = warning;
  static const Color severityHigh = brandClay;
  static const Color severityCritical = danger;

  static const Color background = bgPrimary;
  static const Color surface = bgCard;
  static const Color cardBg = bgCard;
  static const Color divider = borderSubtle;

  // ---- Tema escuro: Ardósia + Verde Selva ------------------------------
  static const Color backgroundDark = Color(0xFF0A0E14);
  static const Color bgSecondaryDark = Color(0xFF111720);
  static const Color bgWellDark = Color(0xFF070A0F);
  static const Color surfaceDark = Color(0xFF131B26);
  static const Color cardBgDark = Color(0xFF131B26);
  static const Color bgElevatedDark = Color(0xFF1F2C3D);
  static const Color borderSubtleDark = Color(0xFF223043);
  static const Color borderStrongDark = Color(0xFF33465E);
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);
  static const Color brandDark = Color(0xFF10B981);
  static const Color brandDarkHover = Color(0xFF059669);
  static const Color brandDarkLight = Color(0xFF34D399);
  static const Color dangerDark = Color(0xFFEF4444);
  static const Color warningDark = Color(0xFFF59E0B);
  static const Color successDark = Color(0xFF10B981);
  static const Color infoDark = Color(0xFF38BDF8);

  /// Cor do risco conforme a quantidade de espécimes no ponto.
  static Color getSeverityColor(int quantity) {
    if (quantity <= 5) return severityLow;
    if (quantity <= 15) return severityMedium;
    if (quantity <= 30) return severityHigh;
    return severityCritical;
  }

  /// Rótulo do risco conforme a quantidade de espécimes no ponto.
  static String getSeverityLabel(int quantity) {
    if (quantity <= 5) return 'Baixa';
    if (quantity <= 15) return 'Média';
    if (quantity <= 30) return 'Alta';
    return 'Crítica';
  }
}

/// Raios de borda (`--radius-*` do web).
class AppRadius {
  AppRadius._();
  static const double xs = 5;
  static const double sm = 8;
  static const double md = 11;
  static const double lg = 15;
  static const double xl = 20;
  static const double xxl = 26;
}

/// Sombras tingidas de marrom (`--shadow-*` do web).
class AppShadows {
  AppShadows._();
  static const Color _ink = Color(0xFF3A2414);

  static final List<BoxShadow> xs = [
    BoxShadow(color: _ink.withValues(alpha: 0.06), blurRadius: 2, offset: const Offset(0, 1)),
  ];
  static final List<BoxShadow> sm = [
    BoxShadow(color: _ink.withValues(alpha: 0.07), blurRadius: 2, offset: const Offset(0, 1)),
    BoxShadow(color: _ink.withValues(alpha: 0.05), blurRadius: 6, offset: const Offset(0, 2)),
  ];
  static final List<BoxShadow> md = [
    BoxShadow(color: _ink.withValues(alpha: 0.06), blurRadius: 4, offset: const Offset(0, 2)),
    BoxShadow(color: _ink.withValues(alpha: 0.09), blurRadius: 20, offset: const Offset(0, 8)),
  ];
  static final List<BoxShadow> lg = [
    BoxShadow(color: _ink.withValues(alpha: 0.07), blurRadius: 8, offset: const Offset(0, 4)),
    BoxShadow(color: _ink.withValues(alpha: 0.13), blurRadius: 40, offset: const Offset(0, 18)),
  ];
  static final List<BoxShadow> brand = [
    BoxShadow(color: AppColors.brandBrown.withValues(alpha: 0.24), blurRadius: 14, offset: const Offset(0, 4)),
  ];
}

/// Famílias tipográficas. Texto em Instrument Sans; todo dado numérico
/// (coordenadas, métricas, rótulos em caixa alta) em JetBrains Mono.
class AppFonts {
  AppFonts._();
  static const String body = 'InstrumentSans';
  static const String mono = 'JetBrainsMono';
}
