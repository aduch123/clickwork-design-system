import 'dart:ui' show FontFeature, FontVariation;
import 'package:flutter/material.dart';
import 'generated_colors.dart';
import 'generated_typography.dart';

enum CwTypeRole { hero, section, spotlight, jobTitle, pay, jobPay }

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
  static const display = 'packages/clickwork_ui/Space Grotesk';
  static const body = 'packages/clickwork_ui/DM Sans';
  static const ethiopic = 'packages/clickwork_ui/Noto Sans Ethiopic';
  static TextStyle text(double size, {FontWeight weight = FontWeight.w400,
    Color color = ink, bool displayFace = false, double? height, double? tracking,
    double? variableWeight, bool numbers = false}) =>
      TextStyle(fontFamily: displayFace ? display : body, fontSize: size,
        fontWeight: weight, color: color, height: height, letterSpacing: tracking,
        fontFamilyFallback: const [ethiopic],
        fontVariations: [FontVariation('wght', variableWeight ?? (weight.index + 1) * 100.0)],
        fontFeatures: numbers ? const [FontFeature.tabularFigures(), FontFeature.liningFigures()] : null);

  /// Reference roles for the current port; visual parity is a separate gate.
  static TextStyle role(CwTypeRole role, {double viewportWidth = 390, Color color = ink}) {
    final token = CwTypeTokens.roles[role.name]!;
    final size = role == CwTypeRole.hero && viewportWidth >= 720
        ? (viewportWidth * .04).clamp(34.0, 46.0).toDouble()
        : viewportWidth < (role == CwTypeRole.hero ? 360 : 341)
            ? token['compactSize'] ?? token['size']!
            : viewportWidth >= 431 ? token['expandedSize'] ?? token['size']! : token['size']!;
    final weight = token['weight']!;
    return text(size, color: color, weight: weight >= 700 ? FontWeight.w700 : FontWeight.w600,
      variableWeight: weight, displayFace: role != CwTypeRole.jobTitle,
      height: token['lineHeight'], tracking: size * token['trackingEm']!,
      numbers: role == CwTypeRole.pay || role == CwTypeRole.jobPay);
  }
  static ThemeData get theme => ThemeData(useMaterial3: true,
    fontFamily: body, fontFamilyFallback: const [ethiopic], colorScheme: ColorScheme.fromSeed(seedColor: jade),
    scaffoldBackgroundColor: ivory);
}
