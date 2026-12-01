/// Dimensões fixas de componentes e ícones (spec §11.3, §12.1, RNF07).
abstract final class AppSizes {
  /// Ícones pequenos (botões, cards).
  static const double iconSm = 20;

  /// Ícones padrão (barra inferior, ações).
  static const double iconMd = 24;

  /// Área mínima de toque (acessibilidade).
  static const double minTouchTarget = 44;

  /// Altura do `BeeButton`.
  static const double buttonHeight = 54;

  /// Diâmetro padrão do `BeeIconButton`.
  static const double iconButton = 40;

  /// Espessura das bordas finas de cards e campos.
  static const double borderThin = 1;

  /// Espessura da borda de seleção e de foco.
  static const double borderThick = 2;

  /// Altura do `BeeSegmentedControl` (normal e compacto).
  static const double segmentedHeight = 40;
  static const double segmentedCompactHeight = 32;

  /// Altura das barras do `BeeStepIndicator`.
  static const double stepIndicatorHeight = 6;

  /// Quadro do ícone do `BeeOptionCard`.
  static const double optionIconBox = 32;

  /// Diâmetro do avatar com iniciais (Perfil).
  static const double avatar = 64;
}
