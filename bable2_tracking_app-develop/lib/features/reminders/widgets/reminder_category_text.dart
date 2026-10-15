import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/reminders/utils/reminder_category_to_string.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class ReminderCategoryText extends StatelessWidget {
  const ReminderCategoryText({
    required this.category,
    super.key,
    this.style,
  });

  final ReminderCategory category;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final categoryText = reminderCategoryToString(l10n, category);
    return Text(categoryText, style: style);
  }
}
