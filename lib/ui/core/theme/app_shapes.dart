import 'package:flutter/material.dart';

abstract final class AppShapes {
  const AppShapes._();

  static const double radius = 24;

  static final CardThemeData card = CardThemeData(
    elevation: 0,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(radius),
    ),
  );

  static final FilledButtonThemeData filledButton = FilledButtonThemeData(
    style: FilledButton.styleFrom(
      maximumSize: const Size.fromHeight(56),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(radius),
      ),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );

  static NavigationBarThemeData navBar(ColorScheme c) => NavigationBarThemeData(
    backgroundColor: c.surface,
    indicatorColor: c.secondaryContainer,
    elevation: 0,
  );
}
