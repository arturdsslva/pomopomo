import 'package:flutter_test/flutter_test.dart';
import 'package:pomopomo/utils/command.dart';
import 'package:pomopomo/utils/result.dart';

void main() {
  group('Command0 -', () {
    test('should be a Command0', () async {
      final command = Command0<void>(() => Future.value(Result.ok(null)));

      await command.execute();

      expect(command, isA<Command0<void>>());
    });
    test('should complete void command', () async {
      final command = Command0<void>(() => Future.value(Result.ok(null)));

      await command.execute();

      expect(command.completed, isTrue);
    });
    test('should complete bool command', () async {
      final command = Command0<bool>(() => Future.value(Result.ok(true)));

      await command.execute();

      expect(command.completed, isTrue);
      expect(command.result!.asOk.value, isTrue);
    });
    test('running should be true', () async {
      final command = Command0<void>(() => Future.value(Result.ok(null)));
      final future = command.execute();

      expect(command.running, isTrue);

      await future;

      expect(command.running, isFalse);
    });
    test('should only run once', () async {
      var count = 0;
      final command = Command0<int>(() => Future.value(Result.ok(count++)));
      final future = command.execute();

      command.execute();
      command.execute();
      command.execute();
      command.execute();

      await future;

      expect(count, 1);
    });
    test('should handle errors', () async {
      final command = Command0<int>(
        () => Future.value(Result.err(Exception('ERR'))),
      );

      await command.execute();

      expect(command.error, isTrue);
      expect(command.result, isA<Err>());
      expect(command.result!.asErr.err.toString(), 'Exception: ERR');
      expect(command.result!.toString(), 'Result<int>.err(Exception: ERR)');
    });

    test('should return result formmated in String on `toString`', () async {
      final command = Command0<int>(() => Future.value(Result.ok(42)));

      await command.execute();

      expect(command.result.toString(), 'Result<int>.ok(42)');
    });
  });
  group('Command1 -', () {
    test('should be a Command0', () async {
      final command = Command1<void, bool>((a) {
        expect(a, true);
        return Future.value(Result.ok(null));
      });

      await command.execute(true);

      expect(command, isA<Command1<void, bool>>());
    });
    test('should complete void command, bool argument', () async {
      final command = Command1<void, bool>((a) {
        expect(a, true);
        return Future.value(Result.ok(null));
      });

      await command.execute(true);

      expect(command.completed, isTrue);
    });
    test('should complete bool command, bool argument', () async {
      final command = Command1<bool, bool>(
        (a) => Future.value(Result.ok(true)),
      );

      await command.execute(true);

      expect(command.completed, isTrue);
      expect(command.result!.asOk.value, isTrue);
    });
    test('should clear result', () async {
      final command = Command1<bool, bool>(
        (a) => Future.value(Result.ok(true)),
      );

      await command.execute(true);

      expect(command.completed, isTrue);
      expect(command.result!.asOk.value, isTrue);

      command.clearResult();

      expect(command.result, null);
    });
  });
}
