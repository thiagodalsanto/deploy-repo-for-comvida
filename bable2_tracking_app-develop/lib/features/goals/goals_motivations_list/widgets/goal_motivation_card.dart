import 'dart:convert';

import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:timeago_flutter/timeago_flutter.dart';

class GoalMotivationCard extends StatelessWidget {
  const GoalMotivationCard({
    required this.description,
    required this.createdAt,
    super.key,
    this.onPressed,
  });

  final String description;
  final DateTime createdAt;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final appLocale = Localizations.localeOf(context);

    return AssistiveUITaskCard(
      actionBarText: l10n.labelPressForDetails,
      actionBarColor: Theme.of(context).colorScheme.background,
      actionBarIcon: Icons.arrow_forward_ios,
      actionBarOnPressed: onPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            const LineSplitter().convert(description).first,
            style: Theme.of(context).textTheme.titleLarge,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
          ),
          Divider(height: 32, color: Theme.of(context).colorScheme.onSurface),
          Timeago(
            builder: (_, value) => Text(
              l10n.labelCreatedAgo(value),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            date: createdAt,
            locale: appLocale.languageCode,
          ),
        ],
      ),
    );
  }
}
