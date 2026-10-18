import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class FormMultipleTimeField extends StatelessWidget {
  const FormMultipleTimeField({
    required this.name,
    required this.labelText,
    required this.addTimeLabel,
    super.key,
    this.initialValue,
    this.onSaved,
  });

  final String name;
  final String labelText;
  final String addTimeLabel;
  final Set<TimeOfDay>? initialValue;
  final ValueChanged<Set<TimeOfDay>?>? onSaved;

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<Set<TimeOfDay>>(
      name: name,
      validator: FormBuilderValidators.required(),
      initialValue: initialValue,
      onSaved: onSaved,
      builder: (FormFieldState<Set<TimeOfDay>> field) {
        final values = field.value?.toList()?..sort((a, b) => a.compareTo(b));

        return InputDecorator(
          decoration: InputDecoration(
            labelText: labelText,
            errorText: field.errorText,
            suffixIcon: Padding(
              padding: const EdgeInsetsDirectional.only(end: 12),
              child: TextButton.icon(
                icon: const Icon(Icons.add),
                label: Text(addTimeLabel),
                onPressed: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (time != null) {
                    final addValues = (values?.toSet() ?? <TimeOfDay>{})..add(time);
                    field.didChange(addValues);
                  }
                },
              ),
            ),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: values?.map((TimeOfDay value) {
                  return InputChip(
                    label: Text(value.format(context)),
                    deleteIconColor: Colors.red,
                    onDeleted: () {
                      field.didChange(
                        field.value?.difference(<TimeOfDay>{value}),
                      );
                    },
                  );
                }).toList() ??
                [],
          ),
        );
      },
    );
  }
}
