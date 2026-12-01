/// Caminhos de todas as rotas do app (spec §5.1).
///
/// Nunca escreva uma rota como string literal fora desta classe.
abstract final class AppRoutes {
  // Autenticação (sem barra inferior).
  static const String splash = '/splash';
  static const String login = '/login';
  static const String forgotPassword = '/esqueci-senha';
  static const String signup = '/cadastro';
  static const String signupData = '/cadastro/dados';

  // Abas do shell.
  static const String home = '/inicio';
  static const String meals = '/refeicoes';
  static const String workouts = '/treinos';
  static const String profile = '/perfil';

  // Pilha da aba Treinos.
  static const String session = '/treinos/sessao';
  static const String sessionSummary = '/treinos/sessao/resumo';
  static const String cardio = '/treinos/cardio';
  static const String progress = '/treinos/progresso';
  static const String progressHistory = '/treinos/progresso/historico';

  // Pilha da aba Perfil.
  static const String editProfile = '/perfil/editar';
  static const String reminders = '/perfil/lembretes';

  // Navigator raiz (sobre o shell, sem barra inferior).
  static const String newMeal = '/refeicao/nova';

  /// Nomes dos parâmetros de path e de query.
  static const String idParam = 'id';
  static const String exerciseQuery = 'exercicio';
  static const String mealTypeQuery = 'tipo';
  static const String dateQuery = 'data';

  /// Segmentos relativos usados na declaração das rotas filhas.
  static const String signupDataSegment = 'dados';
  static const String sessionSegment = 'sessao';
  static const String sessionSummarySegment = 'sessao/resumo';
  static const String exerciseSegment = 'exercicio/:$idParam';
  static const String cardioSegment = 'cardio';
  static const String progressSegment = 'progresso';
  static const String progressHistorySegment = 'historico';
  static const String editProfileSegment = 'editar';
  static const String remindersSegment = 'lembretes';
  static const String editMealPattern = '/refeicao/:$idParam/editar';

  /// Rotas acessíveis sem login.
  static const Set<String> publicRoutes = {
    login,
    forgotPassword,
    signup,
    signupData,
  };

  /// `/treinos/sessao/exercicio/:id`
  static String exercise(String exerciseId) =>
      '$session/exercicio/${Uri.encodeComponent(exerciseId)}';

  /// `/treinos/progresso?exercicio=ID`
  static String progressOf([String? exerciseId]) =>
      _withQuery(progress, {exerciseQuery: exerciseId});

  /// `/treinos/progresso/historico?exercicio=ID`
  static String progressHistoryOf(String exerciseId) =>
      _withQuery(progressHistory, {exerciseQuery: exerciseId});

  /// `/refeicao/nova?tipo=&data=aaaa-MM-dd`
  static String newMealWith({String? mealType, DateTime? date}) => _withQuery(
    newMeal,
    {mealTypeQuery: mealType, dateQuery: date == null ? null : _isoDate(date)},
  );

  /// `/refeicao/:id/editar`
  static String editMeal(String mealId) =>
      '/refeicao/${Uri.encodeComponent(mealId)}/editar';

  static String _withQuery(String path, Map<String, String?> query) {
    final params = {
      for (final e in query.entries)
        if (e.value != null && e.value!.isNotEmpty) e.key: e.value!,
    };
    if (params.isEmpty) return path;
    return Uri(path: path, queryParameters: params).toString();
  }

  static String _isoDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
