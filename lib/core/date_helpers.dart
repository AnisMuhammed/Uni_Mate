import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/generated/app_localizations.dart';

const String _arabicDigits = '٠١٢٣٤٥٦٧٨٩';

/// Converts Arabic-Indic digits to Western digits so dates look consistent
/// with the rest of the interface (which uses Latin numbers).
String _latinDigits(String value) {
  var result = value;
  for (var index = 0; index < _arabicDigits.length; index++) {
    result = result.replaceAll(_arabicDigits[index], '$index');
  }
  return result;
}

String _format(BuildContext context, DateTime date, String pattern) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  try {
    return _latinDigits(DateFormat(pattern, locale).format(date));
  } catch (_) {
    return _latinDigits(MaterialLocalizations.of(context).formatFullDate(date));
  }
}

/// Example: `السبت 28 نوفمبر 2026`.
String fullDate(BuildContext context, DateTime date) =>
    _format(context, date, 'EEEE d MMMM yyyy');

/// Example: `28 نوفمبر`.
String dayMonth(BuildContext context, DateTime date) =>
    _format(context, date, 'd MMMM');

/// Example: `نوفمبر – ديسمبر 2026`.
String monthRange(BuildContext context, DateTime first, DateTime last) {
  final firstMonth = _format(context, first, 'MMMM');
  final lastMonth = _format(context, last, 'MMMM yyyy');
  return '$firstMonth – $lastMonth';
}

/// Example: `09:30 ص`.
String timeOfDate(BuildContext context, DateTime date) {
  final formatted = _latinDigits(
    MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(date)),
  );
  // Pad a single-digit hour (e.g. `9:30` → `09:30`) to match the reference.
  return formatted.replaceFirstMapped(
    RegExp(r'^(\d):'),
    (match) => '0${match[1]}:',
  );
}

/// `اليوم 09:30 ص` / `أمس 02:15 م` / `28 نوفمبر`.
String relativeDateTime(
  BuildContext context,
  DateTime date, {
  DateTime? now,
}) {
  final loc = AppLocalizations.of(context)!;
  final current = now ?? DateTime.now();
  final today = DateTime(current.year, current.month, current.day);
  final target = DateTime(date.year, date.month, date.day);
  final difference = today.difference(target).inDays;

  final time = timeOfDate(context, date);
  if (difference == 0) {
    return '${loc.today} $time';
  }
  if (difference == 1) {
    return '${loc.yesterday} $time';
  }
  return dayMonth(context, date);
}
