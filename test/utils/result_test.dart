import 'package:flutter_test/flutter_test.dart';
import 'package:pomopomo/utils/result.dart';

void main() {
  group('Result -', () {
    final exc = Exception('err');
    test('result.Ok', () {
      final result = Result<int>.ok(5);

      expect(result, isA<Result>());
      expect(result.asOk.value, isA<int>());
      expect(result.asOk.value, 5);
      expect(result.asOk.toString(), 'Result<int>.ok(5)');
    });
    test('Result.err', () {
      final result = Result<void>.err(exc);

      expect(result, isA<Result>());
      expect(result.asErr.err, isA<Exception>());
      expect(result.asErr.err, exc);
      expect(result.asErr.toString(), 'Result<void>.err($exc)');
    });
  });
}
