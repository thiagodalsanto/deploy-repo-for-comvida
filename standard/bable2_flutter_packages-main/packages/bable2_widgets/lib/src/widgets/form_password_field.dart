import 'package:bable2_widgets/src/models/models.dart';
import 'package:bable2_widgets/src/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class FormPasswordField extends StatefulWidget {
  const FormPasswordField({
    required this.name,
    required this.labelText,
    super.key,
    this.prefixIconData = Icons.lock,
    this.initialValue,
    this.autofocus = false,
    this.textInputAction,
    this.onSubmitted,
    this.onSaved,
    this.validate = true,
    this.hintString = const PasswordHintString(),
  });

  final String name;
  final String labelText;
  final IconData prefixIconData;
  final String? initialValue;
  final ValueChanged<String?>? onSubmitted;
  final ValueChanged<String?>? onSaved;
  final bool autofocus;
  final TextInputAction? textInputAction;
  final bool validate;
  final PasswordHintString hintString;

  @override
  State<FormPasswordField> createState() => _FormPasswordFieldState();
}

class _FormPasswordFieldState extends State<FormPasswordField> {
  late bool _isVisible;
  late bool _hasMinLengthEight;
  late bool _hasOneLowercase;
  late bool _hasOneUppercase;
  late bool _hasOneNumber;
  late bool _hasOneSymbol;

  @override
  void initState() {
    super.initState();

    _isVisible = false;
    _onChanged(widget.initialValue);

    if (widget.validate == false) {
      _hasMinLengthEight = true;
      _hasOneLowercase = true;
      _hasOneUppercase = true;
      _hasOneNumber = true;
      _hasOneSymbol = true;
    }
  }

  void _onChanged(String? value) {
    if (widget.validate == false) return;

    if (value == null) {
      return setState(() {
        _hasMinLengthEight = false;
        _hasOneLowercase = false;
        _hasOneUppercase = false;
        _hasOneNumber = false;
        _hasOneSymbol = false;
      });
    }

    setState(() {
      _hasMinLengthEight = value.length >= 8;
      _hasOneLowercase = value.contains(RegExp('[a-z]'));
      _hasOneUppercase = value.contains(RegExp('[A-Z]'));
      _hasOneNumber = value.contains(RegExp('[0-9]'));
      _hasOneSymbol = value.contains(
        RegExp(r'''[-#!\$@£%\^&\*\(\)_\+\|~=`\{\}\[\]:";'<>\?,\.\/ ]'''),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FormBuilderTextField(
          name: widget.name,
          decoration: InputDecoration(
            prefixIcon: Icon(widget.prefixIconData),
            labelText: widget.labelText,
            suffixIcon: IconButton(
              onPressed: () => setState(() {
                _isVisible = !_isVisible;
              }),
              icon: _isVisible
                  ? const Icon(
                      Icons.visibility,
                    )
                  : const Icon(
                      Icons.visibility_off,
                      color: Colors.grey,
                    ),
            ),
          ),
          validator: FormBuilderValidators.compose([
            /// Makes this field required
            FormBuilderValidators.required(),

            (val) {
              if (_hasMinLengthEight == false ||
                  _hasOneLowercase == false ||
                  _hasOneUppercase == false ||
                  _hasOneNumber == false ||
                  _hasOneSymbol == false) {
                return widget.hintString.errorPasswordRequirementsNotMeet;
              }
              return null;
            }
          ]),
          obscureText: !_isVisible,
          autocorrect: false,
          keyboardType: _isVisible ? TextInputType.visiblePassword : TextInputType.text,
          initialValue: widget.initialValue,
          autofocus: widget.autofocus,
          textInputAction: widget.textInputAction,
          onChanged: _onChanged,
          onSubmitted: widget.onSubmitted,
          onSaved: widget.onSaved,
        ),
        if (widget.validate) ...[
          const SizedBox(height: 24),
          FieldValidatorHint(
            hintText: widget.hintString.hasMinLengthEight,
            isValid: _hasMinLengthEight,
          ),
          const SizedBox(height: 16),
          FieldValidatorHint(
            hintText: widget.hintString.hasOneLowercase,
            isValid: _hasOneLowercase,
          ),
          const SizedBox(height: 16),
          FieldValidatorHint(
            hintText: widget.hintString.hasOneUppercase,
            isValid: _hasOneUppercase,
          ),
          const SizedBox(height: 16),
          FieldValidatorHint(
            hintText: widget.hintString.hasOneNumber,
            isValid: _hasOneNumber,
          ),
          const SizedBox(height: 16),
          FieldValidatorHint(
            hintText: widget.hintString.hasOneSymbol,
            isValid: _hasOneSymbol,
          ),
        ],
      ],
    );
  }
}
