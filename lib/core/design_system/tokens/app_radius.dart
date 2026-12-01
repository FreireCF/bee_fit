import 'package:flutter/painting.dart';

/// Raios de borda do BeeFit (spec §11.3).
abstract final class AppRadius {
  /// Chips.
  static const double sm = 8;

  /// Campos, ícones e botões de ação.
  static const double md = 12;

  /// Cards.
  static const double lg = 16;

  /// Cards de grupo e topo de bottom sheets.
  static const double xl = 20;

  /// Badges, botões circulares e controle segmentado.
  static const double pill = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
}
