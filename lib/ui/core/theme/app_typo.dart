import 'package:flutter/material.dart';

abstract final class AppTypo {
  const AppTypo._();

  static const String _brand = 'GoogleSansFlex';
  static const String _body = 'RobotoFlex';

  static TextTheme apply(TextTheme base) => base
      .apply(fontFamily: _body)
      .copyWith(
        displayLarge: base.displayLarge?.copyWith(fontFamily: _brand),
        displayMedium: base.displayMedium?.copyWith(fontFamily: _brand),
        displaySmall: base.displaySmall?.copyWith(fontFamily: _brand),
        headlineLarge: base.headlineLarge?.copyWith(fontFamily: _brand),
        headlineMedium: base.headlineMedium?.copyWith(fontFamily: _brand),
        headlineSmall: base.headlineSmall?.copyWith(fontFamily: _brand),
      );
}
