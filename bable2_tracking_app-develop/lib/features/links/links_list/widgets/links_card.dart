import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class LinksCard extends StatelessWidget {
  const LinksCard({
    required this.title,
    required this.description,
    super.key,
    this.onPressed,
  });

  final String title;
  final String description;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListItemCard(
      actionBarText: l10n.labelPressToVisitWebsite,
      actionBarColor: Theme.of(context).colorScheme.background,
      actionBarIcon: Icons.arrow_forward_ios,
      actionBarOnPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
