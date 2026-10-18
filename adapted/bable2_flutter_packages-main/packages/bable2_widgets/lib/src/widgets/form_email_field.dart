import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class FormEmailField extends StatelessWidget {
  const FormEmailField({
    required this.name,
    required this.labelText,
    super.key,
    this.prefixIconData = Icons.email,
    this.initialValue,
    this.autofocus = false,
    this.textInputAction,
    this.onSubmitted,
    this.onSaved,
  });

  final String name;
  final String labelText;
  final IconData prefixIconData;
  final String? initialValue;
  final ValueChanged<String?>? onSubmitted;
  final ValueChanged<String?>? onSaved;
  final bool autofocus;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      name: name,
      decoration: InputDecoration(
        prefixIcon: Icon(prefixIconData),
        labelText: labelText,
      ),
      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(),
        FormBuilderValidators.email(),
      ]),
      keyboardType: TextInputType.emailAddress,
      initialValue: initialValue,
      autofocus: autofocus,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      onSaved: onSaved,
    );
  }
}
