# Design system — Bicudos (app Flutter)

Este app segue o design system do projeto web **Bicudos** (`/home/takayuki/dev/Bicudos`,
tokens em `src/styles/variables.css`). Os valores foram extraídos de lá; se algo mudar no web,
atualize `lib/core/constants/app_colors.dart` e `lib/core/theme/app_theme.dart`.

## Onde cada coisa vive

| Arquivo | Conteúdo |
|---|---|
| `lib/core/constants/app_colors.dart` | `AppColors` (paleta), `AppRadius`, `AppShadows`, `AppFonts` |
| `lib/core/theme/app_theme.dart` | `AppTheme.lightTheme/darkTheme` + helpers `AppTheme.mono()` e `AppTheme.eyebrow()` |
| `lib/core/widgets/bicudos_logo.dart` | Sinete do bicudo (SVG do web) + palavra "BICUDOS" |
| `assets/fonts/` | Instrument Sans e JetBrains Mono (OFL), embutidas para funcionar offline |

## Princípios

- **Profundidade por luz, não por sombra.** A página é areia média (`bgPrimary`); os cartões são
  *mais claros* que a página (`bgCard`). Sombras são curtas e tingidas de marrom (`AppShadows`).
- **Sem gradientes de "template".** Superfícies chapadas, bordas finas (`borderSubtle`).
- **Todo dado numérico em mono.** Coordenadas, métricas, quantidades e rótulos em caixa alta usam
  JetBrains Mono (`AppTheme.mono()` / `AppTheme.eyebrow()`). Texto corrido usa Instrument Sans.
- **Cor carrega significado.** Terracota = marca/ação; verde/ouro/argila/vermelho = risco.

## Paleta (tema claro: Areia Tostada & Terracota Agronômica)

| Token | Valor | Uso |
|---|---|---|
| `bgPrimary` | `#E9DFCE` | fundo da página |
| `bgCard` | `#F7F2E8` | cartões, AppBar, campos |
| `bgElevated` | `#FDFBF6` | diálogos, bottom sheets, login |
| `bgWell` | `#DDD0B9` | superfície rebaixada (listas, abas, avisos) |
| `borderSubtle` / `borderStrong` | `#D6C8B0` / `#BEAA8C` | bordas |
| `textPrimary` / `textSecondary` / `textMuted` | `#2A1D13` / `#6A5744` / `#7C6852` | texto |
| `brandBrown` (alias `primary`) | `#8A4A24` | marca, botões, foco, ícones |
| `brandBrownDeep` / `brandBrownPale` | `#5A2D12` / `#C79770` | variações da marca |
| `brandGold` / `brandClay` | `#A9711B` / `#9C5A32` | acentos |
| `info` | `#1F6C8C` | informação (azul pluviométrico) |
| `danger` / `warning` / `success` | `#A83232` / `#A9711B` / `#3F6B2B` | estados |

**Risco** (cor do selo/marcador): `severityLow` = `success`, `severityMedium` = `warning`,
`severityHigh` = `brandClay`, `severityCritical` = `danger`.

**Tema escuro** (Ardósia Tecnológica & Verde Selva): `backgroundDark #0A0E14`, cartões `#131B26`,
marca `#10B981`, texto `#F1F5F9`. Definido em `AppTheme.darkTheme`.

## Forma e tipografia

- Raios: `xs 5`, `sm 8`, `md 11` (botões, campos), `lg 15` (cartões), `xl 20` (diálogos, sheets), `xxl 26`.
- Botão primário: terracota, texto branco, peso 600, raio `md`, sem elevação.
- AppBar: superfície clara (`bgCard`) com borda inferior e ícones terracota — não é mais verde.

## Divergências conhecidas em relação ao web

1. **Faixas de risco.** O web classifica por contagem: Baixo `<3`, Moderado `3–5`, Alto `6–9`,
   Crítico `≥10`. O app usa `≤5`, `≤15`, `≤30`, `>30` (rótulos Baixa/Média/Alta/Crítica).
   Só as **cores** foram alinhadas; os limites e rótulos não foram alterados (há testes em
   `test/pest_record_test.dart`). Decidir qual regra é a oficial antes de unificar.

## Claro e escuro

O app segue o sistema por padrão (`ThemeMode.system`); no perfil (ícone da conta) há o seletor
**Aparência: Sistema / Claro / Escuro**, salvo no aparelho (`lib/core/theme/theme_provider.dart`).

**Nas telas, use sempre `context.pal.*`** (`lib/core/theme/app_palette.dart`), nunca `AppColors.*`:
`AppColors` guarda as constantes do tema claro e não muda com o modo. A paleta escura espelha
`[data-theme="dark"]` do web: fundo `#0A0E14`, cartões `#131B26`, marca verde `#10B981`, texto
`#F1F5F9`. No escuro o texto sobre a marca e sobre os selos de risco é escuro
(`context.pal.onBrand` / `onSeverity`), como no web.
