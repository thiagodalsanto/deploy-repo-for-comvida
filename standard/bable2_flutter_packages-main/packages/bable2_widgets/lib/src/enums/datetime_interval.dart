import 'package:bable2_widgets/src/models/models.dart';

enum DateTimeInterval {
  today,
  yesterday,
  lastWeek,
  lastMonth,
  custom;

  String toHumanString(DateTimeIntervalString intervalString) {
    switch (this) {
      case DateTimeInterval.today:
        return intervalString.today;
      case DateTimeInterval.yesterday:
        return intervalString.yesterday;
      case DateTimeInterval.lastWeek:
        return intervalString.lastWeek;
      case DateTimeInterval.lastMonth:
        return intervalString.lastMonth;
      case DateTimeInterval.custom:
        return intervalString.custom;
    }
  }
}
