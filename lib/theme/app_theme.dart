import 'package:flutter/material.dart';

class AppTheme {
  static final light = ThemeData(
    colorSchemeSeed: Colors.indigo,
    useMaterial3: true,
  );

  static final dark = ThemeData(
    colorSchemeSeed: Colors.indigo,
    brightness: Brightness.dark,
    useMaterial3: true,
  );
}
