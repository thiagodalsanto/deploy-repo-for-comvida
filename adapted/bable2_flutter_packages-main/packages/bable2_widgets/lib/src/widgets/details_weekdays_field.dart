import 'package:bable2_widgets/src/models/models.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/date_symbols.dart';
import 'package:weekday_selector/weekday_selector.dart';

class DetailsWeekdaysField extends StatelessWidget {
  const DetailsWeekdaysField({
    required this.title,
    required this.value,
    super.key,
  });

  final String title;
  final Weekdays value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final dateSymbols = dateTimeSymbolMap()['$locale'] as DateSymbols;

    final values = <bool>[
      value.sunday,
      value.monday,
      value.tuesday,
      value.wednesday,
      value.thursday,
      value.friday,
      value.saturday,
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '$title:',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          WeekdaySelector(
            onChanged: (_) => {},
            values: values,
            firstDayOfWeek: dateSymbols.FIRSTDAYOFWEEK + 1,
            shortWeekdays: dateSymbols.STANDALONENARROWWEEKDAYS,
            weekdays: dateSymbols.STANDALONEWEEKDAYS,
          ),
        ],
      ),
    );
  }
}
