import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';

String formatDate(BuildContext context, DateTime date) =>
    MaterialLocalizations.of(context).formatMediumDate(date);

String formatLongDate(BuildContext context, DateTime date) =>
    DateFormat.yMMMMEEEEd(_locale(context)).format(date);

String formatDateTime(BuildContext context, DateTime date) =>
    '${formatDate(context, date)}, '
    '${formatTimeOfDay(context, TimeOfDay.fromDateTime(date))}';

String formatTimeOfDay(BuildContext context, TimeOfDay time) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      time,
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );

String formatTimeValue(BuildContext context, TimeOfDayValue time) =>
    formatTimeOfDay(context, TimeOfDay(hour: time.hour, minute: time.minute));

String formatMinutesOfDay(BuildContext context, int minutes) => formatTimeOfDay(
  context,
  TimeOfDay(hour: minutes ~/ 60 % 24, minute: minutes % 60),
);

/// "7 h 05": the French way, also readable in English.
String formatDuration(int minutes) =>
    '${minutes ~/ 60} h ${(minutes % 60).toString().padLeft(2, '0')}';

String formatCountdown(Duration d) =>
    '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

String formatSignedDecimal(BuildContext context, double value) =>
    NumberFormat('+0.0;-0.0', _locale(context)).format(value);

String _locale(BuildContext context) =>
    Localizations.localeOf(context).toString();
