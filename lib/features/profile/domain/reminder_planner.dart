/// Uma notificação do lembrete diário, já com data e texto.
class ReminderSlot {
  const ReminderSlot({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
  });

  /// Id fixo do dia (0 = hoje … 6 = daqui a 6 dias).
  final int id;

  /// Horário local em que a notificação aparece.
  final DateTime at;
  final String title;
  final String body;

  @override
  bool operator ==(Object other) =>
      other is ReminderSlot &&
      other.id == id &&
      other.at == at &&
      other.title == title &&
      other.body == body;

  @override
  int get hashCode => Object.hash(id, at, title, body);

  @override
  String toString() => 'ReminderSlot($id, $at, $body)';
}

/// Regras do lembrete diário (spec §4.9).
class ReminderPlanner {
  const ReminderPlanner();

  /// Dias agendados de uma vez, a partir de hoje.
  static const int daysAhead = 7;

  /// Ids fixos: `firstId` … `firstId + 6`.
  static const int firstId = 100;

  static const String title = 'BeeFit';
  static const String baseBody =
      'Não perca seu streak! Registre uma refeição ou um treino hoje.';

  /// "HH:mm" → (hora, minuto); inválido → `null`.
  static (int, int)? parseTime(String value) {
    final match = RegExp(r'^(\d{2}):(\d{2})$').firstMatch(value);
    if (match == null) return null;
    final hour = int.parse(match[1]!);
    final minute = int.parse(match[2]!);
    if (hour > 23 || minute > 59) return null;
    return (hour, minute);
  }

  /// (hora, minuto) → "HH:mm".
  static String formatTime(int hour, int minute) =>
      '${hour.toString().padLeft(2, '0')}:'
      '${minute.toString().padLeft(2, '0')}';

  /// Notificações dos próximos [daysAhead] dias no horário [time].
  ///
  /// Pula hoje se hoje já foi cumprido ou se o horário já passou. O texto
  /// acrescenta "Você está em N dias." com a sequência que estará valendo
  /// naquele dia se nada mais for registrado até lá.
  List<ReminderSlot> plan({
    required DateTime now,
    required String time,
    required int streak,
    required bool todayDone,
  }) {
    final parsed = parseTime(time);
    if (parsed == null) return const [];
    final (hour, minute) = parsed;

    return [
      for (var day = 0; day < daysAhead; day++)
        if (_include(day, now, hour, minute, todayDone))
          ReminderSlot(
            id: firstId + day,
            at: DateTime(now.year, now.month, now.day + day, hour, minute),
            title: title,
            body: bodyFor(_streakOn(day, streak, todayDone)),
          ),
    ];
  }

  /// Texto da notificação para a sequência [streak].
  static String bodyFor(int streak) {
    if (streak <= 0) return baseBody;
    final days = streak == 1 ? '1 dia' : '$streak dias';
    return '$baseBody Você está em $days.';
  }

  static bool _include(
    int day,
    DateTime now,
    int hour,
    int minute,
    bool todayDone,
  ) {
    if (day > 0) return true;
    if (todayDone) return false;
    final at = DateTime(now.year, now.month, now.day, hour, minute);
    return at.isAfter(now);
  }

  /// Sequência no dia `hoje + day`, supondo que nada mais seja registrado:
  /// hoje vale a atual; amanhã só continua se hoje foi cumprido; depois
  /// disso a sequência já terá sido quebrada.
  static int _streakOn(int day, int streak, bool todayDone) => switch (day) {
    0 => streak,
    1 => todayDone ? streak : 0,
    _ => 0,
  };
}
