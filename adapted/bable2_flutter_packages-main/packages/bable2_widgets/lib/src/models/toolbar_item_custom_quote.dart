import 'package:advanced_markdown_toolbar/advanced_markdown_toolbar.dart';
import 'package:bable2_widgets/src/models/models.dart';
import 'package:flutter/material.dart';

const IconData _defaultIcon = Icons.format_quote;
const String _defaultTooltip = 'Quote';
const ToolbarFormatOption _defaultFormatOption = ToolbarFormatOption.template;
const bool _defaultNewLine = true;
const String _defaultText = 'Example quote';

class ToolbarItemCustomQuote extends ToolbarItemButton
    implements ToolbarItemFormatTemplate {
  const ToolbarItemCustomQuote({
    required super.order,
    required super.enabled,
    required super.icon,
    required super.formatOption,
    required this.preFormatTemplate,
    required this.template,
    super.newLine,
    super.tooltip,
  });

  factory ToolbarItemCustomQuote.withDefaultValues({
    required int order,
    bool? enabled,
    IconData? icon,
    String? tooltip,
    ToolbarFormatOption? formatOption,
    bool? newLine,
    Future<ItemCustomQuote?> Function(String text, int? index)?
        preFormatTemplate,
    String Function(dynamic item)? template,
  }) {
    return ToolbarItemCustomQuote(
      order: order,
      enabled: enabled ?? true,
      icon: icon ?? _defaultIcon,
      tooltip: tooltip ?? _defaultTooltip,
      formatOption: formatOption ?? _defaultFormatOption,
      newLine: newLine ?? _defaultNewLine,
      preFormatTemplate: preFormatTemplate ??
          (text, _) async => ItemCustomQuote(
                quote: text.isEmpty ? _defaultText : text,
              ),
      template:
          template ?? (item) => '\\quote{${(item as ItemCustomQuote).quote}}',
    );
  }

  @override
  final Future<ItemCustomQuote?> Function(String text, int? index)
      preFormatTemplate;

  @override
  final String Function(dynamic item) template;
}
