/// Validações de formulário (spec §4.1). Retornam a mensagem de erro em
/// pt-BR ou `null` quando o valor é válido, no formato do `FormField`.
abstract final class Validators {
  static const int minPasswordLength = 8;
  static const int minAge = 14;
  static const int maxAge = 100;
  static const double minWeightKg = 30;
  static const double maxWeightKg = 300;
  static const int minHeightCm = 120;
  static const int maxHeightCm = 230;
  static const int minManualKcal = 800;
  static const int maxManualKcal = 6000;

  static final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final RegExp _decimal = RegExp(r'^\d+([,.]\d)?$');

  static String? name(String? value) {
    if ((value ?? '').trim().length < 2) return 'Informe seu nome completo.';
    return null;
  }

  static String? email(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return 'Informe seu e-mail.';
    if (!_email.hasMatch(v)) return 'E-mail inválido.';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Informe sua senha.';
    if (v.length < minPasswordLength) {
      return 'A senha deve ter pelo menos $minPasswordLength caracteres.';
    }
    return null;
  }

  /// Valida a confirmação contra a senha digitada.
  static String? Function(String?) confirmPassword(String password) {
    return (value) {
      if ((value ?? '').isEmpty) return 'Confirme sua senha.';
      if (value != password) return 'As senhas não coincidem.';
      return null;
    };
  }

  static String? age(String? value) {
    final v = int.tryParse((value ?? '').trim());
    if (v == null || v < minAge || v > maxAge) {
      return 'Entre $minAge e $maxAge anos.';
    }
    return null;
  }

  static String? weight(String? value) {
    final v = parseDecimal(value);
    if (v == null || v < minWeightKg || v > maxWeightKg) {
      return 'Entre ${minWeightKg.toInt()} e ${maxWeightKg.toInt()} kg.';
    }
    return null;
  }

  static String? height(String? value) {
    final v = int.tryParse((value ?? '').trim());
    if (v == null || v < minHeightCm || v > maxHeightCm) {
      return 'Entre $minHeightCm e $maxHeightCm cm.';
    }
    return null;
  }

  /// Meta calórica manual (T21): inteiro de 800 a 6000 kcal.
  static String? manualCalorieGoal(String? value) {
    final v = int.tryParse((value ?? '').trim());
    if (v == null || v < minManualKcal || v > maxManualKcal) {
      return 'Entre 800 e 6.000 kcal.';
    }
    return null;
  }

  /// Escolha obrigatória (sexo, nível de atividade, objetivo).
  static String? requiredChoice(Object? value, String message) =>
      value == null ? message : null;

  /// Lê "72,5" (ou "72.5") com no máximo uma casa decimal.
  static double? parseDecimal(String? value) {
    final v = (value ?? '').trim();
    if (!_decimal.hasMatch(v)) return null;
    return double.parse(v.replaceAll(',', '.'));
  }
}
