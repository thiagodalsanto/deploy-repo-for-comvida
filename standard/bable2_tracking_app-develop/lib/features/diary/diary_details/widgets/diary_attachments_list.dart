import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_details/cubit/diary_attachments_cubit.dart';
import 'package:bable2_tracking_app/features/diary/diary_details/widgets/diary_attachment_card.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/repositories/environment_repository.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiaryAttachmentsList extends StatelessWidget {
  const DiaryAttachmentsList({required this.attachments, super.key});

  final List<FileDocument> attachments;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void deleteAttachment(FileDocument attachment) {
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
  title: Text(l10n.diaryAttachmentDelete),
  content: Text(l10n.diaryAttachmentDeleteConfirm),
  actions: [
  TextButton(onPressed: () { Navigator.of(context).maybePop(); }, child: Text(l10n.labelCancel)),
  TextButton(onPressed: () { Navigator.of(context).maybePop(); context.read<DiaryAttachmentsCubit>().deleteAttachment(attachment); }, child: Text(l10n.labelDelete)),
],
),
      );
    }

    return BlocBuilder<DiaryAttachmentsCubit, DiaryAttachmentsState>(
      builder: (context, state) {
        if (state is DiaryAttachmentsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          children: [
            ...attachments.map((attachment) {
              return DiaryAttachmentCard(
                mimetype: attachment.mimetype,
                name: attachment.originalFilename,
                createdAt: attachment.createdAt,
                onOpenPressed: () => openUrl(
                  context: context,
                  url: '${context.read<EnvironmentRepository>().staticFilesUrl}/${attachment.filename}',
                  errorColor: Theme.of(context).colorScheme.error,
                  errorText: l10n.errorCouldNotOpenAttachment,
                ),
                onDeletePressed: () => deleteAttachment(attachment),
              );
            }),
          ],
        );
      },
    );
  }
}
