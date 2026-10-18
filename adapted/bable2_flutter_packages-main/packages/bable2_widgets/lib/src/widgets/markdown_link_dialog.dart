import 'package:advanced_markdown_toolbar/advanced_markdown_toolbar.dart';
import 'package:bable2_widgets/src/enums/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class MarkdownLinkDialog extends StatefulWidget {
  const MarkdownLinkDialog({
    required this.initialText,
    super.key,
    this.title = 'Insert link',
    this.textLabel = 'Text',
    this.hrefLabel = 'URL',
    this.titleLabel = 'Title (optional)',
    this.linkTypeLabel = 'Link type',
    this.cancelLabel = 'Cancel',
    this.confirmLabel = 'Confirm',
    this.linkTypeLinkText = 'Link',
    this.linkTypeGlossaryText = 'Glossary',
    this.linkTypeRouteText = 'Route',
    this.glossaryEntryIdLabel = 'Glossary entry ID',
    this.routeLabel = 'Route',
    this.routeProgressOverviewLabel = 'Progress overview',
    this.routeGoalsListLabel = 'Goals list',
    this.routeGoalsCreateLabel = 'Create goal',
    this.routeGoalsMotivationsListLabel = "Goal's motivations list",
    this.routeGoalsMotivationsCreateLabel = "Create goal's motivation",
    this.routeGoalsStepsListLabel = "Goal's steps list",
    this.routeGoalsStepsCreateLabel = "Create goal's step",
    this.routeDiaryListLabel = 'Diary entries list',
    this.routeGoalsDiaryCreateLabel = 'Create diary entry',
    this.routeRemindersListLabel = 'Reminders list',
    this.routeRemindersCreateLabel = 'Create reminder',
    this.routeTestimonialsSurvivorsLabel = 'Survivors testimonials',
    this.routeTestimonialsCaregiversLabel = 'Caregivers testimonials',
    this.routeTestimonialsFavoritesLabel = 'Favorites testimonials',
    this.routeGlossaryListLabel = 'Glossary list',
    this.routeFaqListLabel = 'FAQ list',
    this.routeLinksListLabel = 'Links list',
    this.routePrivacyNoteLabel = 'Privacy note',
  });

  final String initialText;
  final String title;
  final String textLabel;
  final String hrefLabel;
  final String titleLabel;
  final String linkTypeLabel;
  final String cancelLabel;
  final String confirmLabel;
  final String linkTypeLinkText;
  final String linkTypeGlossaryText;
  final String linkTypeRouteText;
  final String glossaryEntryIdLabel;
  final String routeLabel;
  final String routeProgressOverviewLabel;
  final String routeGoalsListLabel;
  final String routeGoalsCreateLabel;
  final String routeGoalsMotivationsListLabel;
  final String routeGoalsMotivationsCreateLabel;
  final String routeGoalsStepsListLabel;
  final String routeGoalsStepsCreateLabel;
  final String routeDiaryListLabel;
  final String routeGoalsDiaryCreateLabel;
  final String routeRemindersListLabel;
  final String routeRemindersCreateLabel;
  final String routeTestimonialsSurvivorsLabel;
  final String routeTestimonialsCaregiversLabel;
  final String routeTestimonialsFavoritesLabel;
  final String routeGlossaryListLabel;
  final String routeFaqListLabel;
  final String routeLinksListLabel;
  final String routePrivacyNoteLabel;

  @override
  State<MarkdownLinkDialog> createState() => _MarkdownLinkDialogState();
}

class _MarkdownLinkDialogState extends State<MarkdownLinkDialog> {
  final _formKey = GlobalKey<FormBuilderState>();

  late bool _autoValidate;

  String? text;
  String? href;
  String? title;
  MarkdownLinkType type = MarkdownLinkType.link;

  @override
  void initState() {
    _autoValidate = false;

    super.initState();
  }

  void onSubmit() {
    if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    Navigator.pop(
      context,
      ItemLink(
        text: text!,
        href: href!,
        title: title,
      ),
    );
  }

  List<DropdownMenuItem<MarkdownLinkType>> _buildTypesItems() {
    return MarkdownLinkType.values.map((type) {
      late final String typeText;
      switch (type) {
        case MarkdownLinkType.link:
          typeText = widget.linkTypeLinkText;
        case MarkdownLinkType.glossary:
          typeText = widget.linkTypeGlossaryText;
        case MarkdownLinkType.route:
          typeText = widget.linkTypeRouteText;
      }

      return DropdownMenuItem(
        value: type,
        child: Text(typeText),
      );
    }).toList();
  }

  List<DropdownMenuItem<String>> _buildRoutesItems() {
    return [
      DropdownMenuItem(
        value: 'progress',
        child: Text(widget.routeProgressOverviewLabel),
      ),
      DropdownMenuItem(
        value: 'goals',
        child: Text(widget.routeGoalsListLabel),
      ),
      DropdownMenuItem(
        value: 'goals/create',
        child: Text(widget.routeGoalsCreateLabel),
      ),
      DropdownMenuItem(
        value: 'goals/motivations',
        child: Text(widget.routeGoalsMotivationsListLabel),
      ),
      DropdownMenuItem(
        value: 'goals/motivations/create',
        child: Text(widget.routeGoalsMotivationsCreateLabel),
      ),
      DropdownMenuItem(
        value: 'goals/steps',
        child: Text(widget.routeGoalsStepsListLabel),
      ),
      DropdownMenuItem(
        value: 'goals/steps/create',
        child: Text(widget.routeGoalsStepsCreateLabel),
      ),
      DropdownMenuItem(
        value: 'diary',
        child: Text(widget.routeDiaryListLabel),
      ),
      DropdownMenuItem(
        value: 'diary/create',
        child: Text(widget.routeGoalsDiaryCreateLabel),
      ),
      DropdownMenuItem(
        value: 'reminders',
        child: Text(widget.routeRemindersListLabel),
      ),
      DropdownMenuItem(
        value: 'reminders/create',
        child: Text(widget.routeRemindersCreateLabel),
      ),
      DropdownMenuItem(
        value: 'testimonials/survivors',
        child: Text(widget.routeTestimonialsSurvivorsLabel),
      ),
      DropdownMenuItem(
        value: 'testimonials/caregivers',
        child: Text(widget.routeTestimonialsCaregiversLabel),
      ),
      DropdownMenuItem(
        value: 'testimonials/favorites',
        child: Text(widget.routeTestimonialsFavoritesLabel),
      ),
      DropdownMenuItem(
        value: 'glossary',
        child: Text(widget.routeGlossaryListLabel),
      ),
      DropdownMenuItem(
        value: 'faq',
        child: Text(widget.routeFaqListLabel),
      ),
      DropdownMenuItem(
        value: 'links',
        child: Text(widget.routeLinksListLabel),
      ),
      DropdownMenuItem(
        value: 'privacy',
        child: Text(widget.routePrivacyNoteLabel),
      ),
    ];
  }

  Widget _buildFormFields() {
    late final Widget linkField;
    switch (type) {
      case MarkdownLinkType.link:
        linkField = FormBuilderTextField(
          name: 'link_href_url',
          decoration: InputDecoration(
            labelText: widget.hrefLabel,
          ),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
            FormBuilderValidators.url(),
          ]),
          keyboardType: TextInputType.url,
          textInputAction: TextInputAction.next,
          onSaved: (newValue) => href = newValue,
        );

      case MarkdownLinkType.glossary:
        linkField = FormBuilderTextField(
          name: 'link_href_glossary',
          decoration: InputDecoration(
            labelText: widget.glossaryEntryIdLabel,
          ),
          validator: FormBuilderValidators.required(),
          onSaved: (newValue) => href = 'glossary://$newValue',
        );
      case MarkdownLinkType.route:
        linkField = FormBuilderDropdown<String>(
          name: 'link_href_route',
          items: _buildRoutesItems(),
          decoration: InputDecoration(
            labelText: widget.routeLabel,
          ),
          focusColor: Colors.transparent,
          validator: FormBuilderValidators.required(),
          onSaved: (newValue) => href = 'route://$newValue',
        );
    }

    return Column(
      children: [
        FormBuilderTextField(
          name: 'link_text',
          decoration: InputDecoration(
            labelText: widget.textLabel,
          ),
          validator: FormBuilderValidators.required(),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          initialValue: widget.initialText,
          onSaved: (newValue) => text = newValue,
        ),
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'link_title',
          decoration: InputDecoration(
            labelText: widget.titleLabel,
          ),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          onSaved: (newValue) => title = newValue,
        ),
        const SizedBox(height: 16),
        FormBuilderDropdown<MarkdownLinkType>(
          name: 'link_type',
          items: _buildTypesItems(),
          decoration: InputDecoration(
            labelText: widget.linkTypeLabel,
          ),
          focusColor: Colors.transparent,
          validator: FormBuilderValidators.required(),
          initialValue: type,
          onChanged: (value) =>
              setState(() => type = value ?? MarkdownLinkType.link),
        ),
        const SizedBox(height: 16),
        linkField,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: Text(widget.title),
      children: [
        Container(
          constraints: const BoxConstraints(minWidth: 500),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: FormBuilder(
            key: _formKey,
            autovalidateMode: _autoValidate
                ? AutovalidateMode.always
                : AutovalidateMode.disabled,
            child: _buildFormFields(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(widget.cancelLabel),
              ),
              TextButton(
                onPressed: onSubmit,
                child: Text(widget.confirmLabel),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
