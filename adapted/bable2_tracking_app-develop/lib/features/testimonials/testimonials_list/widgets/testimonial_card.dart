import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/testimonials/utils/testimonial_media.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class TestimonialCard extends StatelessWidget {
  const TestimonialCard({
    required this.name,
    required this.summary,
    required this.cover,
    super.key,
    this.age,
    this.onPressed,
  });

  final String name;
  final int? age;
  final String summary;
  final FileDocument cover;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListItemCard(
      actionBarText: l10n.testimonialsReadHistory,
      actionBarColor: Theme.of(context).colorScheme.background,
      actionBarIcon: Icons.arrow_forward_ios,
      actionBarOnPressed: onPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: TestimonialMediaImage(filename: cover.filename, height: 250),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(age == null ? name : '$name, $age', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(summary, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
