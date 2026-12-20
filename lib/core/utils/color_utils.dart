import 'package:material_ui/material_ui.dart';

/// "#E62429" veya "E62429" -> Color. Hatalı formatta mor döner.
Color colorFromHex(String hex) {
  var h = hex.replaceFirst('#', '');
  if (h.length == 6) h = 'FF$h';
  final value = int.tryParse(h, radix: 16);
  return value == null ? const Color(0xFF6200EE) : Color(value);
}