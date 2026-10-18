import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openUrl({
  required BuildContext context,
  required String url,
  Color errorColor = Colors.red,
  String errorText = 'Could not open external resource',
}) async {
  try {
    final parsedUri = Uri.parse(url);
    await launchUrl(
      parsedUri,
      mode: kIsWeb == true
          ? LaunchMode.platformDefault
          : Platform.isAndroid
              ? LaunchMode.externalApplication
              : LaunchMode.platformDefault,
    );
  } catch (_) {
    if (!context.mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: errorColor,
          content: Text(errorText),
        ),
      );
  }
}
