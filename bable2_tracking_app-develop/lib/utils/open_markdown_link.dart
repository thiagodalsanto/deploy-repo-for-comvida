import 'package:bable2_tracking_app/features/glossary/glossary.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

void openMarkdownLink(BuildContext context, String? href) {
  final l10n = context.l10n;

  if (href == null) return;

  final uri = Uri.parse(href);
  if (uri.scheme == 'glossary') {
    final glossaryId = uri.host;

    showGlossaryDetailsDialog(
      context,
      glossaryId,
    );
  } else if (uri.scheme == 'route') {
    final location = '/${uri.host}${uri.path}';
    context.beamToNamed(location);
  } else {
    openUrl(
      context: context,
      url: href,
      errorColor: Theme.of(context).colorScheme.error,
      errorText: l10n.errorCouldNotOpenExternalResource,
    );
  }
}
