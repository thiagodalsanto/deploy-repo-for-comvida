import 'package:bable2_widgets/src/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/date_symbols.dart';
import 'package:weekday_selector/weekday_selector.dart';

class FormWeekdaysField extends StatelessWidget {
  const FormWeekdaysField({
    required this.name,
    required this.labelText,
    super.key,
    this.initialValue,
    this.onSaved,
  });

  final String name;
  final String labelText;
  final Weekdays? initialValue;
  final ValueChanged<Weekdays?>? onSaved;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final dateSymbols = dateTimeSymbolMap()['$locale'] as DateSymbols;

    return FormBuilderField<Weekdays>(
      name: name,
      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(),
        (weekdays) {
          if (weekdays == null) {
            return null;
          }

          if (weekdays.sunday ||
              weekdays.monday ||
              weekdays.tuesday ||
              weekdays.wednesday ||
              weekdays.thursday ||
              weekdays.friday ||
              weekdays.saturday) {
            return null;
          }

          return FormBuilderLocalizations.current.requiredErrorText;
        }
      ]),
      initialValue: initialValue,
      onSaved: onSaved,
      builder: (FormFieldState<Weekdays> field) {
        final values = List<bool>.filled(7, false);
        if (field.value != null) {
          values[0] = field.value!.sunday;
          values[1] = field.value!.monday;
          values[2] = field.value!.tuesday;
          values[3] = field.value!.wednesday;
          values[4] = field.value!.thursday;
          values[5] = field.value!.friday;
          values[6] = field.value!.saturday;
        }

        return InputDecorator(
          decoration: InputDecoration(
            labelText: labelText,
            errorText: field.errorText,
          ),
          child: WeekdaySelector(
            onChanged: (int day) {
              final index = day % 7;
              values[index] = !values[index];

              final weekdays = Weekdays(
                sunday: values[0],
                monday: values[1],
                tuesday: values[2],
                wednesday: values[3],
                thursday: values[4],
                friday: values[5],
                saturday: values[6],
              );
              field.didChange(weekdays);
            },
            values: values,
            firstDayOfWeek: dateSymbols.FIRSTDAYOFWEEK + 1,
            shortWeekdays: dateSymbols.STANDALONENARROWWEEKDAYS,
            weekdays: dateSymbols.STANDALONEWEEKDAYS,
          ),
        );
      },
    );
  }
}
