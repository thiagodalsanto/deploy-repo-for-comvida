import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:timeago_flutter/timeago_flutter.dart';

class DiaryAttachmentCard extends StatelessWidget {
  const DiaryAttachmentCard({
    super.key,
    this.name,
    this.mimetype,
    this.createdAt,
    this.onOpenPressed,
    this.onDeletePressed,
  });

  final String? name;
  final String? mimetype;
  final DateTime? createdAt;
  final VoidCallback? onOpenPressed;
  final VoidCallback? onDeletePressed;

  IconData _iconDataByMimetype(String? mimetype) {
    if (mimetype == null) return Icons.file_copy;

    if (mimetype.startsWith('audio/')) {
      return Icons.music_note;
    }
    if (mimetype.startsWith('image/')) {
      return Icons.image;
    }
    if (mimetype.startsWith('video/')) {
      return Icons.video_library;
    }

    return Icons.file_copy;
  }

  Color _iconColorByMimetype(String? mimetype) {
    if (mimetype == null) return Colors.grey;

    if (mimetype.startsWith('audio/')) {
      return Colors.green;
    }
    if (mimetype.startsWith('image/')) {
      return Colors.blue;
    }
    if (mimetype.startsWith('video/')) {
      return Colors.purple;
    }

    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final appLocale = Localizations.localeOf(context);

    return ListTile(
      leading: Icon(
        _iconDataByMimetype(mimetype),
        size: 36,
      ),
      iconColor: _iconColorByMimetype(mimetype),
      title: Text(name ?? l10n.labelUnnamed),
      subtitle: createdAt != null
          ? Timeago(
              builder: (_, value) => Text(l10n.labelAddedAgo(value)),
              date: createdAt!,
              locale: appLocale.languageCode,
            )
          : null,
      trailing: AssistiveUIIconButton(
        onPressed: onDeletePressed,
        icon: Icons.delete_forever,
        iconColor: Colors.red,
        color: Colors.transparent,
        size: const Size(40, 40),
        iconSize: 24,
      ),
      onTap: onOpenPressed,
    );
  }
}
