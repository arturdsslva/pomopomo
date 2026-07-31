import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pomopomo/ui/core/theme/app_theme.dart';

void main() {
  test('light/dark theme use same seed', () {
    expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
    expect(AppTheme.light.colorScheme.brightness, Brightness.light);
    expect(
      AppTheme.dark.colorScheme.primary,
      isNot(AppTheme.light.colorScheme.primary),
    );
  });
  testWidgets('build and render in both dark/light theme', (tester) async {
    for (final t in [AppTheme.light, AppTheme.dark]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: t,
          home: const Scaffold(body: SizedBox()),
        ),
      );
      expect(tester.takeException(), isNull);
    }
  });
}
