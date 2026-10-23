import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/app/widgets/dropdown_no_highlight_theme.dart';
import 'package:bable2_tracking_app/features/diary/diary.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/widgets/widgets.dart';
import 'package:bable2_tracking_app/features/diary/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class DiaryCreateEditPage extends StatelessWidget {
  const DiaryCreateEditPage({super.key, this.diaryEntryId});

  final String? diaryEntryId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DiaryCreateEditCubit(
        bable2Repository: context.read<Bable2Repository>(),
      )..fetchData(diaryEntryId),
      child: const DiaryCreateEditView(),
    );
  }
}

class DiaryCreateEditView extends StatefulWidget {
  const DiaryCreateEditView({super.key});

  @override
  State<DiaryCreateEditView> createState() => _DiaryCreateEditViewState();
}

class _DiaryCreateEditViewState extends State<DiaryCreateEditView> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  DiaryEntryCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
  }

  List<DropdownMenuItem<DiaryEntryCategory>> _buildCategoryItems() {
    final manualCategories = [
      DiaryEntryCategory.speakingAbility,
      DiaryEntryCategory.motorAbility,
      DiaryEntryCategory.conquest,
      DiaryEntryCategory.feeding,
      DiaryEntryCategory.fatigueState,
      DiaryEntryCategory.bloodPressureMeasurement,
      DiaryEntryCategory.healthQuestionnaire,
      DiaryEntryCategory.medicationIntake,
      DiaryEntryCategory.recoveryProgress,
      DiaryEntryCategory.symptom,
    ];

    return manualCategories
        .map(
          (category) => DropdownMenuItem(
            value: category,
            child: DiaryEntryCategoryText(category: category),
          ),
        )
        .toList();
  }

  Widget _buildExtraFields(DiaryEntry? initialValues) {
    if (_selectedCategory == DiaryEntryCategory.bloodPressureMeasurement) {
      return CategoryBloodPressureFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          bloodPressureMeasurement: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == DiaryEntryCategory.conquest) {
      return CategoryConquestFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          conquest: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == DiaryEntryCategory.fatigueState) {
      return CategoryFatigueFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          fatigueState: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == DiaryEntryCategory.feeding) {
      return CategoryFeedingFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          feeding: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == DiaryEntryCategory.medicationIntake) {
      return CategoryMedicationIntakeFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          medicationIntake: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == DiaryEntryCategory.recoveryProgress) {
      return CategoryRecoveryProgressFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          recoveryProgress: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == DiaryEntryCategory.symptom) {
      return CategorySymptomFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          symptom: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == DiaryEntryCategory.healthQuestionnaire) {
      return CategoryHealthQuestionnaireFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          healthQuestionnaire: (value) => value,
          orElse: () => null,
        ),
      );
    }

    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentTheme = UILightTheme.diary;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.diary
    //         : UIDarkTheme.diary;

    void onCategoryChanged(DiaryEntryCategory? category) {
      _formKey.currentState?.fields.forEach((key, value) {
        if (key != 'category') {
          value.didChange(null);
        }
      });

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields = null;

      setState(() => _selectedCategory = category);
    }

    void onSubmit() {
      if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
        setState(() {
          _autoValidate = true;
        });
        return;
      }

      if (_selectedCategory == DiaryEntryCategory.motorAbility) {
        context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
            const CreateUpdateDiaryEntryExtraFields.motorAbility();
      } else if (_selectedCategory == DiaryEntryCategory.speakingAbility) {
        context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
            const CreateUpdateDiaryEntryExtraFields.speakingAbility();
      }

      context.read<DiaryCreateEditCubit>().submitForm();
    }

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
      child: Theme(
        data: currentTheme,
        child: Scaffold(
          appBar: AppBar(
            title: GestureDetector(
              onTap: () => Navigator.of(context).maybePop(),
              child: Text(l10n.labelPrevious),
            ),
            centerTitle: false,
            leading: AssistiveUIIconButton(
              icon: Icons.arrow_back,
              onPressed: () => Navigator.of(context).maybePop(),
              iconColor: Theme.of(context).colorScheme.onSurface,
              color: Colors.transparent,
              size: const Size(48, 48),
              iconSize: 24,
              enableHaptic: false,
              showFeedback: false,
            ),
          ),
          floatingActionButton:
              BlocBuilder<DiaryCreateEditCubit, DiaryCreateEditState>(
                buildWhen: (previous, current) =>
                    previous is DiaryCreateEditSubmitting ||
                    current is DiaryCreateEditSubmitting ||
                    current is DiaryCreateEditReady,
                builder: (context, state) {
                  if (state is DiaryCreateEditSubmitting) {
                    return FloatingActionButton(
                      onPressed: null,
                      child: CircularProgressIndicator(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    );
                  }

                  final isNewEntry = context
                      .read<DiaryCreateEditCubit>()
                      .isNewEntry;
                  return AssistiveUIButton(
                    onPressed: onSubmit,
                    label: isNewEntry == true ? l10n.labelAdd : l10n.labelSave,
                    icon: isNewEntry == true ? Icons.add : Icons.save,
                    size: const Size(160, 56),
                    color: Theme.of(context).colorScheme.primaryContainer,
                    fontColor: Theme.of(context).colorScheme.onPrimaryContainer,
                    elevation: 1,
                  );
                },
              ),
          body: SafeArea(
            child: BlocConsumer<DiaryCreateEditCubit, DiaryCreateEditState>(
              listener: (context, state) {
                if (state is DiaryCreateEditReady) {
                  _selectedCategory = state.diaryEntry?.category;
                }

                if (state is DiaryCreateEditError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is DiaryCreateEditSuccess) {
                  if (state.isNewEntry == false) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.diaryEntryEditSuccessMessage),
                          backgroundColor: Colors.green[300],
                        ),
                      );

                    // Refresh the details
                    if (state.diaryEntry != null) {
                      context.read<DiaryDetailsCubit>().fetchData(
                        state.diaryEntry!.id,
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.diaryEntryCreateSuccessMessage),
                          backgroundColor: Colors.green[300],
                        ),
                      );
                  }

                  // Refresh the diary list
                  context.read<DiaryListBloc>()
                    ..clearFilters()
                    ..add(DiaryListFetchEvent());

                  Navigator.of(context).maybePop();
                }
              },
              buildWhen: (previous, current) =>
                  current is DiaryCreateEditLoading ||
                  current is DiaryCreateEditReady,
              builder: (context, state) {
                if (state is DiaryCreateEditReady) {
                  final initialValues = state.diaryEntry;

                  return Column(
                    children: [
                      HeaderText(
                        title: state.isNewEntry == true
                            ? l10n.diaryEntryNewLabel
                            : l10n.diaryEntryEditLabel,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(
                            top: 8,
                            bottom: 88,
                            left: 16,
                            right: 16,
                          ),
                          child: FormBuilder(
                            key: _formKey,
                            autovalidateMode: _autoValidate
                                ? AutovalidateMode.always
                                : AutovalidateMode.disabled,
                            child: Column(
                              children: [
                                if (state.isNewEntry == true) ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Text(
                                      l10n.diaryCreateEntryHeader,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.headlineMedium,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                DropdownNoHighlightTheme(
                                  child:
                                      FormBuilderDropdown<DiaryEntryCategory>(
                                        name: 'category',
                                        items: _buildCategoryItems(),
                                        decoration: InputDecoration(
                                          labelText:
                                              l10n.diaryFieldCategoryLabel,
                                        ),
                                        validator:
                                            FormBuilderValidators.required(),
                                        initialValue: initialValues?.category,
                                        autofocus: true,
                                        onChanged: onCategoryChanged,
                                      ),
                                ),
                                _buildExtraFields(initialValues),
                                const SizedBox(height: 16),
                                FormBuilderTextField(
                                  name: 'notes',
                                  decoration: InputDecoration(
                                    labelText: l10n.diaryFieldNotesLabel,
                                  ),
                                  minLines: 3,
                                  maxLines: null,
                                  keyboardType: TextInputType.multiline,
                                  initialValue: initialValues?.notes,
                                  onSaved: (newValue) =>
                                      context
                                              .read<DiaryCreateEditCubit>()
                                              .diaryFields
                                              .notes =
                                          newValue,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ),
      ),
    );
  }
}
