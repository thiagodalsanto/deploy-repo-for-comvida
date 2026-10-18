import 'package:advanced_markdown_toolbar/advanced_markdown_toolbar.dart';
import 'package:bable2_widgets/src/models/models.dart';
import 'package:bable2_widgets/src/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class MarkdownEditor extends StatefulWidget {
  const MarkdownEditor({
    required this.name,
    required this.labelText,
    super.key,
    this.initialValue,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.onImagePressed,
    this.tooltipHeading,
    this.tooltipBold,
    this.tooltipItalic,
    this.tooltipStrikethrough,
    this.tooltipLink,
    this.tooltipImage,
    this.tooltipUnorderedList,
    this.tooltipOrderedList,
    this.tooltipCheckbox,
    this.tooltipHorizontalRule,
    this.tooltipCustomQuote,
  });

  final String name;
  final String labelText;

  final String? initialValue;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String?>? onSaved;
  final Future<String?> Function()? onImagePressed;
  final String? tooltipHeading;
  final String? tooltipBold;
  final String? tooltipItalic;
  final String? tooltipStrikethrough;
  final String? tooltipLink;
  final String? tooltipImage;
  final String? tooltipUnorderedList;
  final String? tooltipOrderedList;
  final String? tooltipCheckbox;
  final String? tooltipHorizontalRule;
  final String? tooltipCustomQuote;

  @override
  State<MarkdownEditor> createState() => _MarkdownEditorState();
}

class _MarkdownEditorState extends State<MarkdownEditor> {
  late final TextEditingController _markdownController;
  late final FocusNode _markdownFocusNode;

  @override
  void initState() {
    _markdownController = TextEditingController(text: widget.initialValue);
    _markdownFocusNode = FocusNode();

    super.initState();
  }

  @override
  void dispose() {
    _markdownController.dispose();
    _markdownFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdvancedMarkdownToolbar(
          controller: _markdownController,
          focusNode: _markdownFocusNode,
          iconColor: theme.colorScheme.onSurface,
          items: ToolbarItems(
            heading: ToolbarItemHeading.withDefaultValues(
              tooltip: widget.tooltipHeading,
            ),
            bold: ToolbarItemBold(tooltip: widget.tooltipBold),
            italic: ToolbarItemItalic(tooltip: widget.tooltipItalic),
            strikethrough: ToolbarItemStrikethrough(
              tooltip: widget.tooltipStrikethrough,
            ),
            link: ToolbarItemLink.withDefaultValues(
              tooltip: widget.tooltipLink,
              preFormatTemplate: (text, _) => showDialog<ItemLink>(
                context: context,
                // TODO Missing apply translations
                builder: (context) => MarkdownLinkDialog(initialText: text),
              ),
            ),
            image: ToolbarItemImage.withDefaultValues(
              tooltip: widget.tooltipImage,
              preFormatTemplate: widget.onImagePressed == null
                  ? null
                  : (text, _) async {
                      final galleryId = await widget.onImagePressed!();

                      if (!mounted) {
                        return ItemImage(alt: text, uri: 'gallery:$galleryId');
                      }
                      return showDialog<ItemImage>(
                        context: context,
                        // TODO Missing apply translations
                        builder: (context) => MarkdownImageDialog(
                          initialText: text,
                          galleryId: galleryId,
                        ),
                      );
                    },
            ),
            unorderedList: ToolbarItemUnorderedList(
              tooltip: widget.tooltipUnorderedList,
            ),
            orderedList: ToolbarItemOrderedList.withDefaultValues(
              tooltip: widget.tooltipOrderedList,
            ),
            checkbox: ToolbarItemCheckbox.withDefaultValues(
              tooltip: widget.tooltipCheckbox,
            ),
            code: ToolbarItemCode(enabled: false),
            quote: ToolbarItemQuote(enabled: false),
            horizontalRule: ToolbarItemHorizontalRule(
              tooltip: widget.tooltipHorizontalRule,
            ),
            customItems: [
              ToolbarItemCustomQuote.withDefaultValues(
                order: 12,
                tooltip: widget.tooltipCustomQuote,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: widget.name,
          controller: _markdownController,
          focusNode: _markdownFocusNode,
          decoration: InputDecoration(
            labelText: widget.labelText,
          ),
          validator: widget.validator,
          keyboardType: TextInputType.multiline,
          minLines: 8,
          maxLines: null,
          onChanged: widget.onChanged,
          onSaved: widget.onSaved,
        ),
      ],
    );
  }
}
