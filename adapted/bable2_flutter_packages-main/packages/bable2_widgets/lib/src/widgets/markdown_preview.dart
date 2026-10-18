import 'package:bable2_widgets/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class MarkdownPreview extends StatelessWidget {
  const MarkdownPreview({
    required this.data,
    super.key,
    this.apiEndpoint,
    this.onTapLink,
  });

  final String data;
  final String? apiEndpoint;
  final MarkdownTapLinkCallback? onTapLink;

  @override
  Widget build(BuildContext context) {
    return MarkdownBody(
      data: data,
      onTapLink: onTapLink,
      imageBuilder: (uri, title, alt) => markdownImageBuilder(
        context: context,
        uri: uri,
        title: title,
        alt: alt,
        apiEndpoint: apiEndpoint,
      ),
      inlineSyntaxes: [MarkdownInlineQuoteSyntax()],
      builders: {
        'quote': MarkdownQuoteElementBuilder(),
      },
    );
  }
}
