import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/models.dart';

class SeedLoader {
  static Future<List<Universe>> load() async {
    final raw = await rootBundle.loadString('assets/data/universes.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return (json['universes'] as List<dynamic>)
        .map((e) => Universe.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}