import 'package:flutter/material.dart';

extension DateFormatting on BuildContext {
  String formatTime(DateTime date) => MaterialLocalizations.of(
    this,
  ).formatTimeOfDay(TimeOfDay.fromDateTime(date));

  String formatShortDate(DateTime date) =>
      MaterialLocalizations.of(this).formatShortDate(date);

  String formatMediumDate(DateTime date) =>
      MaterialLocalizations.of(this).formatMediumDate(date);
}
