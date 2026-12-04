import 'package:flutter/material.dart';
import 'generated_colors.dart';

abstract final class CW {
  static const petrol = CwColors.petrol;
  static const jade = CwColors.jade;
  static const mint = CwColors.mint;
  static const ivory = CwColors.ivory;
  static const amber = CwColors.amber;
  static const ink = CwColors.ink;
  static const muted = CwColors.muted;
  static const line = CwColors.line;
  static const white = CwColors.white;
  static const soft = CwColors.soft;
  static const display = 'Space Grotesk';
  static const body = 'DM Sans';
  static TextStyle text(double size, {FontWeight weight = FontWeight.w400,
    Color color = ink, bool displayFace = false, double? height, double? tracking}) =>
      TextStyle(fontFamily: displayFace ? display : body, fontSize: size,
        fontWeight: weight, color: color, height: height, letterSpacing: tracking);
  static ThemeData get theme => ThemeData(useMaterial3: true,
    fontFamily: body, colorScheme: ColorScheme.fromSeed(seedColor: jade),
    scaffoldBackgroundColor: ivory);
}
