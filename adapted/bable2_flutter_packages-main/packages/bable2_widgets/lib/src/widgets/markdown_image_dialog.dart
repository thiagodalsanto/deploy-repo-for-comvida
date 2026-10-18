import 'package:advanced_markdown_toolbar/advanced_markdown_toolbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class MarkdownImageDialog extends StatefulWidget {
  const MarkdownImageDialog({
    required this.initialText,
    super.key,
    this.galleryId,
    this.title = 'Insert image',
    this.uriLabel = 'Image URI',
    this.altLabel = 'Alternative text (optional)',
    this.titleLabel = 'Title (optional)',
    this.cancelLabel = 'Cancel',
    this.confirmLabel = 'Confirm',
  });

  final String initialText;
  final String? galleryId;
  final String title;
  final String uriLabel;
  final String altLabel;
  final String titleLabel;
  final String cancelLabel;
  final String confirmLabel;

  @override
  State<MarkdownImageDialog> createState() => _MarkdownImageDialogState();
}

class _MarkdownImageDialogState extends State<MarkdownImageDialog> {
  final _formKey = GlobalKey<FormBuilderState>();

  late bool _autoValidate;

  String? alt;
  String? uri;
  String? title;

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
      ItemImage(
        uri: uri!,
        alt: alt,
        title: title,
      ),
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        FormBuilderTextField(
          name: 'image_uri',
          decoration: InputDecoration(
            labelText: widget.uriLabel,
          ),
          validator: FormBuilderValidators.required(),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          initialValue:
              widget.galleryId != null ? 'gallery://${widget.galleryId}' : null,
          onSaved: (newValue) => uri = newValue,
        ),
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'image_alt',
          decoration: InputDecoration(
            labelText: widget.altLabel,
          ),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          initialValue: widget.initialText,
          onSaved: (newValue) => alt = newValue,
        ),
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'image_title',
          decoration: InputDecoration(
            labelText: widget.titleLabel,
          ),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          onSaved: (newValue) => title = newValue,
          onSubmitted: (_) => onSubmit(),
        ),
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
