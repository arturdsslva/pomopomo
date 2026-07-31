import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_shapes.dart';
import 'app_typo.dart';

abstract final class AppTheme {
  const AppTheme._();

  static ThemeData get dark => mountBy(AppColors.dark);
  static ThemeData get light => mountBy(AppColors.light);

  static ThemeData mountBy(ColorScheme scheme) {
    final base = ThemeData(colorScheme: scheme);
    return base.copyWith(
      textTheme: AppTypo.apply(base.textTheme),
      cardTheme: AppShapes.card,
      filledButtonTheme: AppShapes.filledButton,
      navigationBarTheme: AppShapes.navBar(scheme),
    );
  }
}
