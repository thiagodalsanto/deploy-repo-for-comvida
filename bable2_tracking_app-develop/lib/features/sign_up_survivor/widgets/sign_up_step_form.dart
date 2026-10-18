import 'package:bable2_tracking_app/app/widgets/assistive_text_scale.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/bloc/sign_up_survivor_page_bloc.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_validation_cubit.dart';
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

    context.read<SignUpSurvivorValidationCubit>().reset();

    _autoValidate = false;
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
      setState(() {
        _autoValidate = true;
      });
      context.read<SignUpSurvivorValidationCubit>().validationFail();
      return;
    }

    context.read<SignUpSurvivorValidationCubit>().validationSuccess();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<
      SignUpSurvivorValidationCubit,
      SignUpSurvivorValidationState
    >(
      listener: (context, state) {
        if (state is SignUpSurvivorValidationRequested) {
          _onSubmit();
        }

        if (state is SignUpSurvivorValidationSuccess) {
          context.read<SignUpSurvivorPageBloc>().add(
            SignUpSurvivorPageNextEvent(),
          );
        }
      },
      child: AssistiveTextScale(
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
      ),
    );
  }
}
