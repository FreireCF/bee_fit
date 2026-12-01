import 'package:flutter/painting.dart';

/// Sombras do BeeFit (spec §11.3).
abstract final class AppShadows {
  /// `#122D58` a 10%, blur 16, sem deslocamento.
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x1A122D58), blurRadius: 16),
  ];

  /// `#000000` a 12%, blur 3, deslocamento (0, 1).
  static const List<BoxShadow> subtle = [
    BoxShadow(color: Color(0x1F000000), blurRadius: 3, offset: Offset(0, 1)),
  ];
}
