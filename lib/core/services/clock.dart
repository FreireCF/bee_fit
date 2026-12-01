import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock.g.dart';

/// Fonte do "agora" do app. Sobrescrita nos testes.
typedef Clock = DateTime Function();

/// Use `ref.read(clockProvider)()` em vez de `DateTime.now()` na lógica.
@Riverpod(keepAlive: true)
Clock clock(Ref ref) => DateTime.now;
