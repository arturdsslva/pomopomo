import 'package:flutter_test/flutter_test.dart';
import 'package:pomopomo/domain/models/backup.model.dart';
import 'package:pomopomo/domain/models/preset.model.dart';
import 'package:pomopomo/domain/models/session.model.dart';

void main() {
  const presets = [
    Preset.classic,
    Preset(
      id: 'deep',
      name: 'deep work',
      focusMin: 50,
      shortStopMin: 10,
      longStopMin: 30,
      pomosUntilLongStop: 2,
      updatedAt: 10,
    ),
  ];

  const sessions = [
    Session(
      id: 's1',
      presetId: 'classic',
      startTime: 1000,
      endTime: 2500,
      plannedDuration: 1500,
      realizedDuration: 1500,
    ),
    Session(
      id: 's2',
      presetId: 'deep',
      startTime: 3000,
      endTime: 4000,
      plannedDuration: 3000,
      realizedDuration: 1000,
    ),
  ];

  const backup = Backup(
    schemaVersion: 1,
    createdAt: 1700000000000,
    appVersion: '0.1.0',
    presets: presets,
    sessions: sessions,
  );

  List<Map<String, dynamic>> asJson(List<Session> list) =>
      list.map((s) => s.toJson()).toList();

  group('serialization -', () {
    test('toJson expands the nested lists', () {
      final json = backup.toJson();

      expect(json['schemaVersion'], 1);
      expect(json['createdAt'], 1700000000000);
      expect(json['appVersion'], '0.1.0');
      expect(json['presets'], [presets[0].toJson(), presets[1].toJson()]);
      expect(json['sessions'], asJson(sessions));
    });

    test('fromJson rebuilds the nested lists as models', () {
      final restored = Backup.fromJson(backup.toJson());

      expect(restored.presets, isA<List<Preset>>());
      expect(restored.sessions, isA<List<Session>>());
      expect(restored.presets, equals(presets));
      expect(asJson(restored.sessions), asJson(sessions));
    });

    test('fromJson keeps the scalar fields', () {
      final restored = Backup.fromJson(backup.toJson());

      expect(restored.schemaVersion, backup.schemaVersion);
      expect(restored.createdAt, backup.createdAt);
      expect(restored.appVersion, backup.appVersion);
    });

    test('empty lists roundtrip', () {
      const empty = Backup(
        schemaVersion: 1,
        createdAt: 0,
        appVersion: '0.0.1',
        presets: [],
        sessions: [],
      );

      final restored = Backup.fromJson(empty.toJson());

      expect(restored.presets, isEmpty);
      expect(restored.sessions, isEmpty);
    });
  });
}
