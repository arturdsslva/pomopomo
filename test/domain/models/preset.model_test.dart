import 'package:flutter_test/flutter_test.dart';
import 'package:pomopomo/domain/models/preset.model.dart';

void main() {
  const base = Preset(
    id: 'p1',
    name: 'foco longo',
    focusMin: 50,
    shortStopMin: 10,
    longStopMin: 20,
    pomosUntilLongStop: 3,
    updatedAt: 1700000000000,
  );

  group('equality -', () {
    test('distinct instances with same values are equal', () {
      final a = base.copyWith();
      final b = base.copyWith();

      expect(identical(a, b), isFalse);
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('every field takes part in the comparison', () {
      final variations = <String, Preset>{
        'id': base.copyWith(id: 'other'),
        'name': base.copyWith(name: 'other'),
        'focusMin': base.copyWith(focusMin: 25),
        'shortStopMin': base.copyWith(shortStopMin: 5),
        'longStopMin': base.copyWith(longStopMin: 15),
        'pomosUntilLongStop': base.copyWith(pomosUntilLongStop: 4),
        'updatedAt': base.copyWith(updatedAt: 1),
      };

      for (final entry in variations.entries) {
        expect(
          entry.value,
          isNot(equals(base)),
          reason: '`${entry.key}` is ignored by ==',
        );
      }
    });

    test('is not equal to a foreign type', () {
      expect(base, isNot(equals(Object())));
    });
  });

  group('serialization -', () {
    test('toJson holds every field', () {
      expect(base.toJson(), {
        'id': 'p1',
        'name': 'foco longo',
        'focusMin': 50,
        'shortStopMin': 10,
        'longStopMin': 20,
        'pomosUntilLongStop': 3,
        'updatedAt': 1700000000000,
      });
    });

    test('roundtrip preserves value and hashCode', () {
      final restored = Preset.fromJson(base.toJson());

      expect(restored, equals(base));
      expect(restored.hashCode, equals(base.hashCode));
    });
  });

  test('classic holds the canonical pomodoro values', () {
    expect(Preset.classic.focusMin, 25);
    expect(Preset.classic.shortStopMin, 5);
    expect(Preset.classic.longStopMin, 15);
    expect(Preset.classic.pomosUntilLongStop, 4);
  });
}
