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

  /// Miniatura do exercício na lista (T13) e no card do exercício (T14).
  static const double thumbnailSm = 56;
  static const double thumbnailLg = 76;

  /// Altura mínima do cartão de grupo muscular (T12).
  static const double groupCardHeight = 132;

  /// Altura das linhas da tabela de séries (T14).
  static const double setRowHeight = 60;

  /// Ícones pequenos de badges e chips.
  static const double iconXs = 14;

  /// Gráfico do Progresso (T18): altura, linha e pontos.
  static const double chartHeight = 150;
  static const double chartLine = 2.5;
  static const double chartDot = 4;
  static const double chartDotHighlight = 5;
  static const double chartHalo = 9;
  static const double chartAxisReserved = 36;

  /// Seletor de período (1M/3M/6M) do card de estatística: ≥ 44 px por
  /// opção (RNF07).
  static const double periodSelectorWidth = 144;

  /// Coluna da data nas linhas do histórico do exercício.
  static const double historyDateWidth = 56;

  /// Círculo do dia na faixa da semana (T07).
  static const double weekDayCircle = 34;

  /// Largura do cartão de tipo de refeição (T08).
  static const double mealTypeCard = 96;

  /// Campo de gramas na lista de itens da refeição (T10).
  static const double gramsField = 88;

  /// Círculo do marco no card "Sua sequência" (Perfil).
  static const double milestoneCircle = 36;

  /// Anel de macro da Home (T06): diâmetro e espessura.
  static const double macroRing = 64;
  static const double macroRingStroke = 6;

  /// Barra "X de META kcal" da Home (T06).
  static const double progressBar = 8;
}
