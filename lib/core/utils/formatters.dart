import 'package:intl/intl.dart';

/// main.dart içinde initializeDateFormatting('tr_TR') çağrılmış olmalı.
String formatDate(DateTime d) => DateFormat('d MMMM y', 'tr_TR').format(d);

String formatMonthYear(DateTime d) => DateFormat('MMMM y', 'tr_TR').format(d);

/// Bugünden hedef tarihe kaç gün var (negatifse geçmiş). DST'den etkilenmez.
int daysUntil(DateTime target) {
  final now = DateTime.now();
  final today = DateTime.utc(now.year, now.month, now.day);
  final t = DateTime.utc(target.year, target.month, target.day);
  return t.difference(today).inDays;
}

String countdownLabel(int days) {
  if (days <= 0) return 'Bugün';
  if (days == 1) return 'Yarın';
  return '$days gün kaldı';
}

String agoLabel(DateTime d) {
  final days = -daysUntil(d.toLocal());
  if (days <= 0) return 'Bugün';
  if (days == 1) return 'Dün';
  if (days < 60) return '$days gün önce';
  return '${days ~/ 30} ay önce';
}

String formatMinutes(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  if (h == 0) return '$m dk';
  return '$h sa $m dk';
}