import 'package:markdown/markdown.dart' as md;

class MarkdownInlineQuoteSyntax extends md.InlineSyntax {
  MarkdownInlineQuoteSyntax() : super(r'\\quote{(.*?)}');

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final textContent = match.group(1)!;

    parser.addNode(md.Element.text('quote', textContent));

    return true;
  }
}
