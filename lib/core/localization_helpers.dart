import '../l10n/generated/app_localizations.dart';

String weekdayLabel(AppLocalizations loc, int weekday) {
  return switch (weekday) {
    DateTime.saturday => loc.sat,
    DateTime.sunday => loc.sun,
    DateTime.monday => loc.mon,
    DateTime.tuesday => loc.tue,
    DateTime.wednesday => loc.wed,
    DateTime.thursday => loc.thu,
    _ => loc.fri,
  };
}

String greeting(AppLocalizations loc, {DateTime? now}) {
  final hour = (now ?? DateTime.now()).hour;
  if (hour < 12) {
    return loc.goodMorning;
  }
  if (hour < 17) {
    return loc.goodAfternoon;
  }
  return loc.goodEvening;
}
