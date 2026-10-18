import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/models/models.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpStepReview extends StatelessWidget {
  const SignUpStepReview({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final fields =
        context.select<SignUpCaregiverFormCubit, SignUpCaregiverFields>(
      (model) => model.fields,
    );

    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
        top: 32,
        right: 16,
        bottom: 16,
      ),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepReviewTitle,
          child:
              BlocBuilder<SignUpCaregiverFormCubit, SignUpCaregiverFormState>(
            builder: (context, state) {
              if (state is SignUpCaregiverFormLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              return Column(
                children: [
                  DetailsField(
                    title: l10n.fieldMarketingLabel,
                    child: Text(
                      fields.marketing ?? false ? l10n.labelYes : l10n.labelNo,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  DetailsField(
                    title: l10n.fieldEmailLabel,
                    child: Text(
                      fields.email ?? '',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  DetailsField(
                    title: l10n.fieldNameLabel,
                    child: Text(
                      fields.name ?? '',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
