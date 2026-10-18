import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/app/widgets/assistive_text_scale.dart';
import 'package:bable2_tracking_app/features/login/cubit/login_cubit.dart';
import 'package:bable2_tracking_app/gen/assets.gen.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class LoginFormPage extends StatelessWidget {
  const LoginFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          LoginCubit(authRepository: context.read<Bable2AuthRepository>()),
      child: const LoginFormView(),
    );
  }
}

class LoginFormView extends StatefulWidget {
  const LoginFormView({super.key});

  @override
  State<LoginFormView> createState() => _LoginFormViewState();
}

class _LoginFormViewState extends State<LoginFormView> {
  bool _autoValidate = false;

  final _formKey = GlobalKey<FormBuilderState>();

  void _onSubmit() {
    if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    context.read<LoginCubit>().submitForm();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // TODO Reimplement Dark theme
    // final logo = MediaQuery.of(context).platformBrightness == Brightness.light
    //     ? Assets.images.logo.image()
    //     : Assets.images.logoWhite.image();

    final formContent = Column(
      children: [
        // FormEmailField(
        //   name: 'email',
        //   labelText: l10n.authUserFieldEmail,
        //   initialValue: context.read<LoginCubit>().fields.email,
        //   autofocus: true,
        //   textInputAction: TextInputAction.next,
        //   onSaved: (newValue) => context.read<LoginCubit>().fields.email = newValue,
        // ),
        AssistiveUITextField(
          color: Theme.of(context).colorScheme.primary,
          padding: 0,
          touchPadding: 0,
          width: double.infinity,
          height: 60,
          label: l10n.authUserFieldEmail,
          autofocus: true,
          isPassword: false,
          initialValue: context.read<LoginCubit>().fields.email,
          textInputAction: TextInputAction.next,
          prefixIconData: Icons.email,
          onSaved: (newValue) =>
              context.read<LoginCubit>().fields.email = newValue,
        ),
        const SizedBox(height: 16),
        // FormPasswordField(
        //   name: 'password',
        //   labelText: l10n.authUserFieldPassword,
        //   initialValue: context.read<LoginCubit>().fields.password,
        //   validate: false,
        //   onSaved: (newValue) => context.read<LoginCubit>().fields.password = newValue,
        //   onSubmitted: (_) => _onSubmit(),
        // ),
        AssistiveUITextField(
          color: Theme.of(context).colorScheme.primary,
          padding: 0,
          touchPadding: 0,
          width: double.infinity,
          height: 60,
          label: l10n.authUserFieldPassword,
          autofocus: false,
          isPassword: false,
          showObscure: true,
          keyboardType: TextInputType.visiblePassword,
          initialValue: context.read<LoginCubit>().fields.password,
          textInputAction: TextInputAction.done,
          prefixIconData: Icons.password,
          onSaved: (newValue) =>
              context.read<LoginCubit>().fields.password = newValue,
          onSubmitted: (_) => _onSubmit(),
        ),
        // TODO Password recovery
        // const SizedBox(height: 32),
        // ElevatedButton(
        //   onPressed: () {},
        //   child: const Text('Esqueci-me da minha palavra-chave'),
        // ),
      ],
    );

    return Stack(
      children: [
        BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginInvalidCredentials) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(l10n.authInvalidCredentials),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
            }

            if (state is LoginFailed) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(l10n.errorUnknown),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
            }

            if (state is LoginSuccess) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(l10n.authSuccess),
                    backgroundColor: Colors.green[300],
                  ),
                );
            }
          },
          builder: (context, state) {
            return AssistiveTextScale(
              child: LogoScaffold(
                appLogo: Assets.images.logo.image(),
                title: l10n.authLogin,
                body: FormBuilder(
                  key: _formKey,
                  autovalidateMode: _autoValidate
                      ? AutovalidateMode.always
                      : AutovalidateMode.disabled,
                  child: state is LoginLoading || state is LoginSuccess
                      ? const Center(child: CircularProgressIndicator())
                      : formContent,
                ),
                bottomBarButtons: [
                  AssistiveUITextButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    label: l10n.labelPrevious,
                    icon: Icons.arrow_back_ios,
                    size: Size(100, 40),
                    fontColor: Theme.of(context).colorScheme.primary,
                  ),
                  AssistiveUIButton(
                    onPressed: state is LoginLoading ? null : _onSubmit,
                    label: l10n.labelNext,
                    icon: Icons.arrow_forward_ios,
                    size: Size(100, 40),
                    fontColor: Theme.of(context).colorScheme.primary,
                    color: Colors.white,
                    elevation: 1,
                    iconEnabled: true,
                    swapIconLabel: true,
                  ),
                  // TextButton.icon(
                  //   onPressed: () => Navigator.of(context).maybePop(),
                  //   icon: const Icon(Icons.arrow_back_ios),
                  //   label: Text(l10n.labelPrevious),
                  // ),
                  // ElevatedButtonIcon(
                  //   onPressed: state is LoginLoading ? null : _onSubmit,
                  //   label: Text(l10n.labelNext),
                  //   icon: const Icon(Icons.arrow_forward_ios),
                  //   swapIconLabel: true,
                  // ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
