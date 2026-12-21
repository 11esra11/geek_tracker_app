import 'package:material_ui/material_ui.dart';

/// "#E62429" veya "E62429" -> Color. Hatalı formatta mor döner.
Color colorFromHex(String hex) {
  var h = hex.replaceFirst('#', '');
  if (h.length == 6) h = 'FF$h';
  final value = int.tryParse(h, radix: 16);
  return value == null ? const Color(0xFF6200EE) : Color(value);
}

/// Rengi koyulaştırır (degrade ikinci rengi için).
Color darken(Color color, [double amount = 0.35]) {
  final hsl = HSLColor.fromColor(color);
  final lightness = (hsl.lightness - amount).clamp(0.0, 1.0).toDouble();
  return hsl.withLightness(lightness).toColor();
}