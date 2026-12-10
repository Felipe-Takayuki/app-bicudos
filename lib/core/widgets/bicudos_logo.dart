import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../theme/app_palette.dart';

/// Sinete do Bicudos (Anthonomus grandis em line-art de traço único), o mesmo
/// do web (`BicudosLogo.jsx`). A cor vem de [color] (padrão: terracota da marca).
class BicudosLogo extends StatelessWidget {
  final double size;
  final bool showText;
  /// Padrão: cor da marca do tema atual (terracota no claro, verde no escuro).
  final Color? color;

  const BicudosLogo({
    super.key,
    this.size = 30,
    this.showText = true,
    this.color,
  });

  String _svg(Color color) {
    final hex = '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
    return '''
<svg viewBox="0 0 64 64" xmlns="http://www.w3.org/2000/svg" fill="none">
  <g transform="translate(-1.95 -1.1)">
    <g stroke="$hex" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round">
      <path d="M24.5 25C26.5 19.5 33 15.5 41 16.2C49.5 17 56 22.5 56.5 30C57 35.5 52 38.5 46 37.6C38 36.4 30 33 26 29.4C25 28.4 24.4 26.6 24.5 25Z"/>
      <path d="M37 21.6C44 23 50 26.6 52.6 31.4"/>
      <path d="M25.4 26.6C21.6 28.8 18 32.6 15.4 37.4C14.6 38.9 14 40.6 13.6 42.2"/>
      <path d="M20 31C17.4 29.6 14.8 28.2 11.8 27.4"/>
      <path d="M32.6 33.2C31.4 36.6 30.4 39.6 29.6 41.6C28.4 43.2 26.6 44.6 24.6 45.4"/>
      <path d="M41.2 36.8C41.4 40.6 41 43.8 40 46C38.8 48 37 49.4 35 50"/>
      <path d="M50 37.6C51.6 40.8 52.8 43.6 54 45.6C55.2 47.4 56.8 48.6 58.6 49"/>
    </g>
    <g fill="$hex">
      <circle cx="27.6" cy="24.6" r="1.3"/>
      <ellipse cx="10.1" cy="26.9" rx="1.9" ry="1.25" transform="rotate(18 10.1 26.9)"/>
    </g>
  </g>
</svg>''';
  }

  @override
  Widget build(BuildContext context) {
    final color = this.color ?? context.pal.brand;
    final mark = SizedBox(
      width: size,
      height: size,
      child: SvgPicture.string(_svg(color), semanticsLabel: 'Bicudos'),
    );
    if (!showText) return mark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        SizedBox(width: size * 0.2),
        Text(
          'BICUDOS',
          style: TextStyle(
            fontFamily: AppFonts.body,
            color: color,
            fontSize: size * 0.58,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            height: 1,
          ),
        ),
      ],
    );
  }
}
