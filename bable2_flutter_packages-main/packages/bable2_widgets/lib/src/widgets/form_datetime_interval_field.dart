import 'package:bable2_widgets/src/enums/enums.dart';
import 'package:bable2_widgets/src/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class FormDateTimeIntervalField extends StatefulWidget {
  const FormDateTimeIntervalField({
    required this.formKey,
    required this.intervalFieldLabelText,
    required this.startDateFieldLabelText,
    required this.endDateFieldLabelText,
    super.key,
    this.fieldName = 'datetime_interval',
    this.locale,
    this.intervalFieldInitialValue,
    this.startDateFieldInitialValue,
    this.endDateFieldInitialValue,
    this.autofocus = false,
    this.onSaved,
    this.intervalString = const DateTimeIntervalString(),
  })  : startDateFieldName = '${fieldName}_start_date',
        endDateFieldName = '${fieldName}_end_date';

  final GlobalKey<FormBuilderState> formKey;
  final String fieldName;
  final Locale? locale;
  final String startDateFieldName;
  final String endDateFieldName;
  final String intervalFieldLabelText;
  final String startDateFieldLabelText;
  final String endDateFieldLabelText;
  final DateTimeInterval? intervalFieldInitialValue;
  final DateTime? startDateFieldInitialValue;
  final DateTime? endDateFieldInitialValue;
  final bool autofocus;
  final void Function(
    DateTimeInterval? dateTimeInterval,
    DateTime? startDate,
    DateTime? endDate,
  )? onSaved;
  final DateTimeIntervalString intervalString;

  @override
  State<FormDateTimeIntervalField> createState() =>
      _FormDateTimeIntervalFieldState();
}

class _FormDateTimeIntervalFieldState extends State<FormDateTimeIntervalField> {
  DateTimeInterval? _selectedInterval;
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;

  @override
  void initState() {
    super.initState();

    _selectedInterval = widget.intervalFieldInitialValue;
    _selectedStartDate = widget.startDateFieldInitialValue;
    _selectedEndDate = widget.endDateFieldInitialValue;
  }

  List<DropdownMenuItem<DateTimeInterval>> _buildIntervalItems() {
    return DateTimeInterval.values
        .map(
          (item) => DropdownMenuItem(
            value: item,
            child: Text(item.toHumanString(widget.intervalString)),
          ),
        )
        .toList();
  }

  void onSaved(DateTimeInterval? dateTimeInterval) {
    if (dateTimeInterval == null) {
      return widget.onSaved?.call(null, null, null);
    }

    switch (dateTimeInterval) {
      case DateTimeInterval.today:
        final today = DateTime.now();
        final startDate = DateTime.utc(today.year, today.month, today.day);
        final endDate = DateTime.utc(
          today.year,
          today.month,
          today.day,
          23,
          59,
          59,
          999,
        );
        return widget.onSaved?.call(dateTimeInterval, startDate, endDate);

      case DateTimeInterval.yesterday:
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        final startDate =
            DateTime.utc(yesterday.year, yesterday.month, yesterday.day);
        final endDate = DateTime.utc(
          yesterday.year,
          yesterday.month,
          yesterday.day,
          23,
          59,
          59,
          999,
        );
        return widget.onSaved?.call(dateTimeInterval, startDate, endDate);

      case DateTimeInterval.lastWeek:
        final today = DateTime.now();
        final lastWeek = today.subtract(const Duration(days: 6));
        final startDate =
            DateTime.utc(lastWeek.year, lastWeek.month, lastWeek.day);
        final endDate = DateTime.utc(
          today.year,
          today.month,
          today.day,
          23,
          59,
          59,
          999,
        );
        return widget.onSaved?.call(dateTimeInterval, startDate, endDate);

      case DateTimeInterval.lastMonth:
        final today = DateTime.now();
        final startDate =
            DateTime.utc(today.year, today.month - 1, today.day + 1);
        final endDate = DateTime.utc(
          today.year,
          today.month,
          today.day,
          23,
          59,
          59,
          999,
        );
        return widget.onSaved?.call(dateTimeInterval, startDate, endDate);

      case DateTimeInterval.custom:
        final startDate = _selectedStartDate != null
            ? DateTime.utc(
                _selectedStartDate!.year,
                _selectedStartDate!.month,
                _selectedStartDate!.day,
              )
            : null;
        final endDate = _selectedEndDate != null
            ? DateTime.utc(
                _selectedEndDate!.year,
                _selectedEndDate!.month,
                _selectedEndDate!.day,
                23,
                59,
                59,
                999,
              )
            : null;
        return widget.onSaved?.call(dateTimeInterval, startDate, endDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FormBuilderDropdown<DateTimeInterval>(
          name: widget.fieldName,
          items: _buildIntervalItems(),
          decoration: InputDecoration(
            labelText: widget.intervalFieldLabelText,
            suffixIcon: _selectedInterval != null
                ? IconButton(
                    onPressed: () => widget
                        .formKey.currentState?.fields[widget.fieldName]
                        ?.didChange(null),
                    icon: const Icon(
                      Icons.clear,
                    ),
                  )
                : null,
          ),
          initialValue: widget.intervalFieldInitialValue,
          autofocus: widget.autofocus,
          onChanged: (value) => setState(() => _selectedInterval = value),
          onSaved: onSaved,
        ),
        if (_selectedInterval == DateTimeInterval.custom) ...[
          const SizedBox(height: 16),
          FormBuilderDateTimePicker(
            name: widget.startDateFieldName,
            inputType: InputType.date,
            locale: widget.locale,
            decoration: InputDecoration(
              labelText: widget.startDateFieldLabelText,
              suffixIcon: _selectedStartDate != null
                  ? IconButton(
                      onPressed: () => widget.formKey.currentState
                          ?.fields[widget.startDateFieldName]
                          ?.didChange(null),
                      icon: const Icon(
                        Icons.clear,
                      ),
                    )
                  : null,
            ),
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(),
              (startDate) {
                if (startDate == null) return null;
                final endDate = _selectedEndDate;
                if (endDate == null) return null;
                if (startDate.isAfter(endDate)) {
                  return widget.intervalString.errorStartDateAfterEndDate;
                }
                return null;
              },
            ]),
            keyboardType: TextInputType.datetime,
            initialValue: widget.startDateFieldInitialValue,
            onChanged: (value) => setState(() => _selectedStartDate = value),
          ),
          const SizedBox(height: 16),
          FormBuilderDateTimePicker(
            name: widget.endDateFieldName,
            inputType: InputType.date,
            locale: widget.locale,
            decoration: InputDecoration(
              labelText: widget.endDateFieldLabelText,
              suffixIcon: _selectedEndDate != null
                  ? IconButton(
                      onPressed: () => widget
                          .formKey.currentState?.fields[widget.endDateFieldName]
                          ?.didChange(null),
                      icon: const Icon(
                        Icons.clear,
                      ),
                    )
                  : null,
            ),
            validator: FormBuilderValidators.required(),
            keyboardType: TextInputType.datetime,
            initialValue: widget.endDateFieldInitialValue,
            onChanged: (value) => setState(() => _selectedEndDate = value),
          ),
        ],
      ],
    );
  }
}
