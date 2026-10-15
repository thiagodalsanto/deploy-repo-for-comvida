import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/reminders/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:timeago_flutter/timeago_flutter.dart';

class ReminderCard extends StatelessWidget {
  const ReminderCard({required this.category, required this.createdAt, super.key, this.onPressed});

  final ReminderCategory category;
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
          ReminderCategoryText(category: category, style: Theme.of(context).textTheme.titleLarge),
          Divider(height: 32, color: Theme.of(context).colorScheme.onSurface),
          Timeago(
            builder: (_, value) =>
                Text(l10n.labelCreatedAgo(value), style: Theme.of(context).textTheme.bodySmall),
            date: createdAt,
            locale: appLocale.languageCode,
          ),
        ],
      ),
    );
  }
}
