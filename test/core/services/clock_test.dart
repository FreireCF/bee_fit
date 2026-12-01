import 'package:bee_fit/core/services/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('clockProvider pode ser sobrescrito nos testes', () {
    final fixed = DateTime(2026, 11, 30, 8, 40);
    final container = ProviderContainer(
      overrides: [clockProvider.overrideWithValue(() => fixed)],
    );
    addTearDown(container.dispose);

    expect(container.read(clockProvider)(), fixed);
  });

  test('por padrão retorna o horário atual', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final before = DateTime.now();
    final now = container.read(clockProvider)();
    expect(now.isBefore(before), isFalse);
  });
}
