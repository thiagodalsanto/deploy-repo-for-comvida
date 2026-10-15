import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/models/sign_up_survivor_fields.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/widgets.dart';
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
        context.select<SignUpSurvivorFormCubit, SignUpSurvivorFields>(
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
          child: BlocBuilder<SignUpSurvivorFormCubit, SignUpSurvivorFormState>(
            builder: (context, state) {
              if (state is SignUpSurvivorFormLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  DetailsField(
                    title: l10n.fieldAgeGroupLabel,
                    child: fields.ageGroup != null
                        ? SignUpAgeGroupText(
                            ageGroup: fields.ageGroup!,
                            style: Theme.of(context).textTheme.titleMedium,
                          )
                        : const Text(''),
                  ),
                  DetailsField(
                    title: l10n.fieldGenderLabel,
                    child: fields.gender != null
                        ? SignUpGenderText(
                            gender: fields.gender!,
                            style: Theme.of(context).textTheme.titleMedium,
                          )
                        : const Text(''),
                  ),
                  DetailsField(
                    title: l10n.fieldLastStrokeLabel,
                    child: fields.lastStroke != null
                        ? SignUpLastStrokeText(
                            lastStroke: fields.lastStroke!,
                            style: Theme.of(context).textTheme.titleMedium,
                          )
                        : const Text(''),
                  ),
                  DetailsField(
                    title: l10n.fieldMoreThanOneStrokeLabel,
                    child: fields.moreThanOneStroke != null
                        ? SignUpMoreThanOneStrokeText(
                            moreThanOneStroke: fields.moreThanOneStroke!,
                            style: Theme.of(context).textTheme.titleMedium,
                          )
                        : const Text(''),
                  ),
                  DetailsField(
                    title: l10n.fieldAutonomyLevelLabel,
                    child: fields.autonomyLevel != null
                        ? SignUpAutonomyLevelText(
                            autonomyLevel: fields.autonomyLevel!,
                            style: Theme.of(context).textTheme.titleMedium,
                          )
                        : const Text(''),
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
