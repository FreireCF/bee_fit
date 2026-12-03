import 'package:flutter/painting.dart';

/// Paleta do BeeFit (spec §11.1). Único lugar do app com cores literais.
abstract final class AppColors {
  static const Color primary = Color(0xFF0066CC);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primarySoft = Color(0xFFE7F3FF);
  static const Color success = Color(0xFF30D158);

  /// Verde para texto sobre fundo claro (contraste 5,3:1, RNF07). O
  /// [success] fica para ícones, barras e fundos.
  static const Color successText = Color(0xFF1E7B34);
  static const Color highlight = Color(0xFFFFD60A);
  static const Color onHighlight = Color(0xFF000000);
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF6C6C70);
  static const Color textTertiary = Color(0xFFC4C4C9);
  static const Color border = Color(0xFFECECEF);
  static const Color divider = Color(0xFFD5D8DE);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF9F9F9);
  static const Color error = Color(0xFFB3261E);

  /// Área sob a linha do gráfico de progresso (primary com 10%).
  static const Color chartArea = Color(0x1A0066CC);

  /// Halo do ponto destacado do gráfico (highlight com 35%).
  static const Color chartHalo = Color(0x59FFD60A);

  /// Fundo de botões só de texto.
  static const Color transparent = Color(0x00000000);
}
