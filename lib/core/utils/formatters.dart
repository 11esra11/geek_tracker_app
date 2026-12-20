import 'package:intl/intl.dart';

/// main.dart içinde initializeDateFormatting('tr_TR') çağrılmış olmalı.
String formatDate(DateTime d) => DateFormat('d MMMM y', 'tr_TR').format(d);