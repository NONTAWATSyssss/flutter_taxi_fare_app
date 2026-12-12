import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const taxiGold = Color(0xFFFFC928);
const ink = Color(0xFF181D27);
const muted = Color(0xFF626A78);
const canvasColor = Color(0xFFFAFAF8);
const _line = Color(0xFFD9DCE1);
const _rounded = BorderRadius.all(Radius.circular(16));
const _border = OutlineInputBorder(
  borderRadius: _rounded,
  borderSide: BorderSide(color: _line),
);
const _buttonLabel = TextStyle(
  fontFamily: 'Kanit',
  fontWeight: FontWeight.w500,
  fontSize: 17,
);

final taxiTheme = ThemeData(
  fontFamily: 'Kanit',
  colorScheme: ColorScheme.fromSeed(seedColor: taxiGold).copyWith(
    primary: const Color(0xFF875700),
    onSurface: ink,
    surface: canvasColor,
  ),
  scaffoldBackgroundColor: canvasColor,
  appBarTheme: const AppBarThemeData(
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    backgroundColor: taxiGold,
    foregroundColor: ink,
    centerTitle: true,
    scrolledUnderElevation: 0,
    titleTextStyle: TextStyle(
      fontFamily: 'Kanit',
      fontWeight: FontWeight.w600,
      fontSize: 23,
      letterSpacing: -0.5,
      color: ink,
    ),
  ),
  inputDecorationTheme: const InputDecorationThemeData(
    filled: true,
    fillColor: Colors.white,
    isDense: true,
    contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    hintStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Color(0xFF747A86),
    ),
    border: _border,
    enabledBorder: _border,
    focusedBorder: OutlineInputBorder(
      borderRadius: _rounded,
      borderSide: BorderSide(color: Color(0xFFD99700), width: 2),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: ink,
      backgroundColor: taxiGold,
      shadowColor: const Color(0x66885700),
      elevation: 3,
      minimumSize: const Size.fromHeight(54),
      textStyle: _buttonLabel,
      shape: const RoundedRectangleBorder(borderRadius: _rounded),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF4A515E),
      backgroundColor: Colors.white,
      side: const BorderSide(color: _line),
      minimumSize: const Size.fromHeight(50),
      textStyle: _buttonLabel,
      shape: const RoundedRectangleBorder(borderRadius: _rounded),
    ),
  ),
  snackBarTheme: const SnackBarThemeData(
    behavior: SnackBarBehavior.floating,
    backgroundColor: Color(0xFF9C3027),
    shape: RoundedRectangleBorder(borderRadius: _rounded),
    contentTextStyle:
        TextStyle(fontFamily: 'Kanit', fontSize: 15, color: Colors.white),
  ),
);
