import 'dart:convert';

import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:timeago_flutter/timeago_flutter.dart';

class GoalStepCard extends StatelessWidget {
  const GoalStepCard({
    required this.step,
    required this.description,
    required this.createdAt,
    required this.started,
    required this.finished,
    super.key,
    this.startedAt,
    this.finishedAt,
    this.onPressed,
  });

  final int step;
  final String description;
  final DateTime createdAt;
  final bool started;
  final DateTime? startedAt;
  final bool finished;
  final DateTime? finishedAt;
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
      backgroundColor: finished == true ? Colors.green[50] : null,
      child: Row(
        children: [
          Text(
            step.toString(),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(width: 32),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  const LineSplitter().convert(description).first,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    decoration: finished == true ? TextDecoration.lineThrough : TextDecoration.none,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
                Divider(height: 32, color: Theme.of(context).colorScheme.onSurface),
                Timeago(
                  builder: (_, value) =>
                      Text(l10n.labelCreatedAgo(value), style: Theme.of(context).textTheme.bodySmall),
                  date: createdAt,
                  locale: appLocale.languageCode,
                ),
                if (startedAt != null) ...[
                  const SizedBox(height: 8),
                  Timeago(
                    builder: (_, value) =>
                        Text(l10n.labelStartedAgo(value), style: Theme.of(context).textTheme.bodySmall),
                    date: startedAt!,
                    locale: appLocale.languageCode,
                  ),
                ],
                if (finishedAt != null) ...[
                  const SizedBox(height: 8),
                  Timeago(
                    builder: (_, value) =>
                        Text(l10n.labelFinishedAgo(value), style: Theme.of(context).textTheme.bodySmall),
                    date: finishedAt!,
                    locale: appLocale.languageCode,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
