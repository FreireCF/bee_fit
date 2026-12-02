import 'package:bee_fit/features/workout/data/dtos/cardio_dto.dart';
import 'package:bee_fit/features/workout/domain/cardio_entry.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final when = DateTime(2026, 9, 28, 7, 30);

  test('entidade → campos da spec §10.1', () {
    final json = CardioDto.fromEntity(
      CardioEntry(
        modalityId: 'corrida',
        dateTime: when,
        durationMin: 30,
        distanceKm: 5.5,
        estimatedKcal: 338,
      ),
    ).toJson();

    expect(json, {
      'modalidade': 'corrida',
      'dataHora': Timestamp.fromDate(when),
      'duracaoMin': 30,
      'distanciaKm': 5.5,
      'kcalEstimadas': 338,
    });
  });

  test('sem distância, o campo não é gravado', () {
    final json = CardioDto.fromEntity(
      CardioEntry(
        modalityId: 'bicicleta',
        dateTime: when,
        durationMin: 45,
        estimatedKcal: 388,
      ),
    ).toJson();
    expect(json.containsKey('distanciaKm'), isFalse);
  });

  test('documento → entidade (distância inteira vira double)', () {
    final entry = CardioDto.fromJson({
      'modalidade': 'caminhada',
      'dataHora': Timestamp.fromDate(when),
      'duracaoMin': 60,
      'distanciaKm': 4,
      'kcalEstimadas': 242,
    }).toEntity('c1');

    expect(
      entry,
      CardioEntry(
        id: 'c1',
        modalityId: 'caminhada',
        dateTime: when,
        durationMin: 60,
        distanceKm: 4.0,
        estimatedKcal: 242,
      ),
    );
  });
}
