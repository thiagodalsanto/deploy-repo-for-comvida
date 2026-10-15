import 'package:bable2_tracking_app/features/sign_up_caregiver/bloc/sign_up_caregiver_page_bloc.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_validation_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class SignUpStepForm extends StatefulWidget {
  const SignUpStepForm({
    required this.title,
    required this.child,
    super.key,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  State<SignUpStepForm> createState() => _SignUpStepFormState();
}

class _SignUpStepFormState extends State<SignUpStepForm> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();

    context.read<SignUpCaregiverValidationCubit>().reset();

    _autoValidate = false;
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
      setState(() {
        _autoValidate = true;
      });
      context.read<SignUpCaregiverValidationCubit>().validationFail();
      return;
    }

    context.read<SignUpCaregiverValidationCubit>().validationSuccess();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCaregiverValidationCubit,
        SignUpCaregiverValidationState>(
      listener: (context, state) {
        if (state is SignUpCaregiverValidationRequested) {
          _onSubmit();
        }

        if (state is SignUpCaregiverValidationSuccess) {
          context
              .read<SignUpCaregiverPageBloc>()
              .add(SignUpCaregiverPageNextEvent());
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          if (widget.subtitle != null) ...[
            const SizedBox(height: 16),
            Text(
              widget.subtitle!,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
          const SizedBox(height: 32),
          FormBuilder(
            key: _formKey,
            autovalidateMode: _autoValidate
                ? AutovalidateMode.always
                : AutovalidateMode.disabled,
            child: widget.child,
          ),
        ],
      ),
    );
  }
}
