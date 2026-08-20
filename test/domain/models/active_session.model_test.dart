import 'package:flutter_test/flutter_test.dart';
import 'package:pomopomo/domain/models/active_session.model.dart';
import 'package:pomopomo/domain/models/preset.model.dart';
import 'package:pomopomo/domain/models/session.type.dart';

void main() {
  final t0 = DateTime.utc(2026, 7, 2, 9);

  int msPast(Duration d) => t0.add(d).millisecondsSinceEpoch;

  ActiveSession running() => ActiveSession(
    type: SessionType.focus,
    startTime: t0.microsecondsSinceEpoch,
    endTime: msPast(const Duration(minutes: 25)),
    pausedTime: null,
    pomosInCycle: 1,
    preset: Preset.classic,
  );

  group('remaining', () {
    test('running: endTime - now', () {
      final session = running();

      expect(session.remainingTime(t0), const Duration(minutes: 25));
      expect(
        session.remainingTime(t0.add(const Duration(minutes: 10))),
        const Duration(minutes: 15),
      );
    });
    test('paused: freezes', () {
      final session = running().stoppedNow(t0.add(const Duration(minutes: 10)));

      expect(
        session.remainingTime(t0.add(const Duration(minutes: 10))),
        const Duration(minutes: 15),
      );
      expect(
        session.remainingTime(t0.add(const Duration(minutes: 30))),
        const Duration(minutes: 15),
      );
    });
    test('negative: never negative time', () {
      final s = running();
      expect(
        s.remainingTime(t0.add(const Duration(minutes: 25))),
        Duration.zero,
      );
      expect(
        s.remainingTime(t0.add(const Duration(minutes: 40))),
        Duration.zero,
      );
    });
  });
  group('finished -', () {
    test('before: false', () {
      expect(
        running().finished(t0.add(const Duration(minutes: 24, seconds: 59))),
        isFalse,
      );
    });
    test('end moment: true', () {
      expect(running().finished(t0.add(const Duration(minutes: 25))), isTrue);
    });
    test('after: true', () {
      expect(running().finished(t0.add(const Duration(minutes: 26))), isTrue);
    });
    test('stopped never finishes', () {
      final session = running().stoppedNow(t0.add(const Duration(minutes: 10)));
      expect(session.finished(t0.add(const Duration(hours: 1))), isFalse);
    });
  });

  group('stopped -', () {
    test('freezes and dont change `EndTime`', () {
      final original = running();
      final stopped = original.stoppedNow(t0.add(const Duration(minutes: 10)));

      expect(stopped.isPaused, isTrue);
      expect(stopped.endTime, original.endTime);
      expect(
        stopped.remainingTime(t0.add(const Duration(minutes: 10))),
        const Duration(minutes: 15),
      );
    });
  });
  group('resume -', () {
    test('time takes pause in consideration', () {
      final stopped = running().stoppedNow(t0.add(const Duration(minutes: 10)));
      final resumed = stopped.resumeNow(t0.add(const Duration(minutes: 13)));

      expect(
        resumed.endTime,
        running().endTime + const Duration(minutes: 3).inMilliseconds,
      );
      expect(resumed.isPaused, isFalse);
    });
  });
  group('serialization -', () {
    test('should produce json', () {
      final session = running();
      final expectedJson = {
        'type': SessionType.focus.name,
        'startTime': t0.microsecondsSinceEpoch,
        'endTime': msPast(const Duration(minutes: 25)),
        'pausedTime': null,
        'pomosInCycle': 1,
        'preset': Preset.classic.toJson(),
      };
      expect(session.toJson(), expectedJson);
    });
    test('should produce session', () {
      final json = running().toJson();
      final session = ActiveSession.fromJson(json);

      expect(session, running());
    });
  });
  group('hashcode -', () {
    test('should be equal', () {
      final s1 = running();
      final s2 = running();

      expect(s1, equals(s2));
      expect(s1.hashCode, equals(s2.hashCode));
      expect(s1.preset, equals(s2.preset));
    });
    test('should not be equal', () {
      final s1 = running().copyWith(pomosInCycle: 6);
      final s2 = running();

      expect(s1, isNot(equals(s2)));
      expect(s1.hashCode, isNot(equals(s2.hashCode)));

      final s1Copy = s1.copyWith(preset: s1.preset.copyWith(name: 'copy'));

      expect(s1Copy.preset, isNot(equals(s1.preset)));
      expect(s1Copy.preset.name, isNot(equals(s1.preset.name)));
      expect(s1Copy.preset.name, 'copy');

      final s2Copy = s2.copyWith(preset: s1.preset.copyWith(id: 'any'));

      expect(s2Copy.preset, isNot(equals(s2.preset)));
      expect(s2Copy.preset.id, isNot(equals(s2.preset.id)));
      expect(s2Copy.preset.name, equals(s2.preset.name));
    });
  });
  group('preset in equality -', () {
    test('sessions differing only by preset are not equal', () {
      final s1 = running();
      final s2 = running().copyWith(
        preset: Preset.classic.copyWith(name: 'outro'),
      );

      expect(s1.preset, isNot(equals(s2.preset)));
      expect(s1, isNot(equals(s2)));
    });

    test('json roundtrip keeps both == and hashCode', () {
      final session = running();
      final restored = ActiveSession.fromJson(session.toJson());

      expect(restored, equals(session));
      expect(restored.hashCode, equals(session.hashCode));
    });
  });
}
