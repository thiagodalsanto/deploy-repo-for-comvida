import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateFormatText extends StatelessWidget {
  const DateFormatText({
    required this.dateTime,
    super.key,
    this.format = 'd MMMM yyyy, HH:mm',
    this.style,
  });

  final dynamic dateTime;
  final String format;
  final TextStyle? style;

  DateTime castDateTime(dynamic dateTime) {
    if (dateTime is DateTime) {
      return dateTime;
    } else if (dateTime is String) {
      return DateTime.parse(dateTime);
    } else {
      throw Exception('Invalid date time type');
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocale = Localizations.localeOf(context);

    return Text(
      DateFormat(
        format,
        appLocale.toString(),
      ).format(castDateTime(dateTime).toLocal()),
      style: style,
    );
  }
}
