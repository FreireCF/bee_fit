import 'package:flutter/widgets.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/profile_enums.dart';

/// Dados validados do [ProfileFormController].
class ProfileFormData {
  const ProfileFormData({
    required this.name,
    required this.sex,
    required this.age,
    required this.weightKg,
    required this.heightCm,
    required this.activityLevel,
    required this.goal,
  });

  final String name;
  final Sex sex;
  final int age;
  final double weightKg;
  final int heightCm;
  final ActivityLevel activityLevel;
  final Goal goal;
}

/// Estado do formulário de dados corporais (T05 e T21): textos digitados e
/// escolhas de sexo, nível de atividade e objetivo.
class ProfileFormController extends ChangeNotifier {
  ProfileFormController({ProfileFormData? initial})
    : name = TextEditingController(text: initial?.name),
      age = TextEditingController(text: initial?.age.toString()),
      weight = TextEditingController(
        text: initial == null ? null : Formatters.decimal(initial.weightKg),
      ),
      height = TextEditingController(text: initial?.heightCm.toString()),
      _sex = initial?.sex,
      _activityLevel = initial?.activityLevel,
      _goal = initial?.goal;

  final TextEditingController name;
  final TextEditingController age;
  final TextEditingController weight;
  final TextEditingController height;

  Sex? _sex;
  ActivityLevel? _activityLevel;
  Goal? _goal;

  Sex? get sex => _sex;
  ActivityLevel? get activityLevel => _activityLevel;
  Goal? get goal => _goal;

  set sex(Sex? value) => _update(() => _sex = value);
  set activityLevel(ActivityLevel? value) =>
      _update(() => _activityLevel = value);
  set goal(Goal? value) => _update(() => _goal = value);

  void _update(VoidCallback change) {
    change();
    notifyListeners();
  }

  /// Monta os dados. Chame só depois de `FormState.validate()` retornar
  /// `true`, quando todos os campos já foram validados.
  ProfileFormData toData() => ProfileFormData(
    name: name.text.trim(),
    sex: _sex!,
    age: int.parse(age.text.trim()),
    weightKg: Validators.parseDecimal(weight.text)!,
    heightCm: int.parse(height.text.trim()),
    activityLevel: _activityLevel!,
    goal: _goal!,
  );

  @override
  void dispose() {
    name.dispose();
    age.dispose();
    weight.dispose();
    height.dispose();
    super.dispose();
  }
}
