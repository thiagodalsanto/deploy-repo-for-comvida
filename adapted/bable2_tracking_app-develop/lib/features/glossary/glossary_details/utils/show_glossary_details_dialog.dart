import 'package:bable2_tracking_app/features/glossary/glossary_details/view/glossary_details_page.dart';
import 'package:flutter/material.dart';

Future<void> showGlossaryDetailsDialog(BuildContext context, String id) async {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext context) {
      return GlossaryDetailsPage(glossaryId: id);
    },
  );
}
