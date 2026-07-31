import 'package:flutter/material.dart';

abstract final class AppColors {
  const AppColors._();

  static const Color seedColor = Color(0xFFFF9000);

  static final ColorScheme light = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: Brightness.light,
    dynamicSchemeVariant: DynamicSchemeVariant.expressive,
  );

  static final ColorScheme dark = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: Brightness.dark,
    dynamicSchemeVariant: DynamicSchemeVariant.expressive,
  );
}
