import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class FormSelectableListField<T> extends StatelessWidget {
  const FormSelectableListField({
    required this.name,
    required this.labelText,
    required this.items,
    required this.itemBuilder,
    super.key,
    this.fieldText,
    this.selectableText,
    this.initialValue,
    this.validator,
    this.onSaved,
  });

  final String name;
  final String labelText;
  final List<T> items;
  final Widget Function(BuildContext, T) itemBuilder;
  final String? fieldText;
  final String? selectableText;
  final T? initialValue;
  final FormFieldValidator<T>? validator;
  final ValueChanged<T?>? onSaved;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FormBuilderField<T>(
      name: name,
      initialValue: initialValue,
      validator: validator,
      onSaved: onSaved,
      builder: (FormFieldState<T> field) {
        return InputDecorator(
          decoration: InputDecoration(
            labelText: labelText,
            errorText: field.errorText,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (fieldText != null) ...[
                Text(
                  fieldText!,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    if (selectableText != null) ...[
                      Text(
                        selectableText!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.dividerColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    const Expanded(child: Divider()),
                  ],
                ),
              ],
              SelectableList<T, T?>(
                physics: const NeverScrollableScrollPhysics(),
                items: items,
                itemBuilder: (context, item, selected, onTap) => ListTile(
                  title: itemBuilder(context, item),
                  selected: selected,
                  onTap: onTap,
                  dense: true,
                ),
                selectedValue: field.value,
                onItemSelected: (item) => field.didChange(item),
                onItemDeselected: (_) => field.didChange(null),
              ),
            ],
          ),
        );
      },
    );
  }
}
