// ignore_for_file: deprecated_member_use

import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/utils/utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  bool _contentReady = false;

  late final String _aboutMarkdown;

  @override
  void initState() {
    super.initState();

    _loadContent();
  }

  Future<void> _loadContent() async {
    _aboutMarkdown = await DefaultAssetBundle.of(context)
        .loadString(await rootBundle.loadString('assets/markdown/about_pt.md'));
    setState(() {
      _contentReady = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Text(l10n.labelPrevious),
          ),
          centerTitle: false,
          leading: AssistiveUIIconButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.of(context).maybePop(),
            iconColor: Theme.of(context).colorScheme.onSurface,
            color: Colors.transparent,
            size: const Size(48, 48),
            iconSize: 24,
            enableHaptic: false,
            showFeedback: false,
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              HeaderText(
                title: l10n.aboutTitle,
              ),
              if (_contentReady == true)
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                    ),
                    child: MarkdownBody(
                      data: _aboutMarkdown,
                      onTapLink: (text, href, title) => openMarkdownLink(context, href),
                      styleSheet: MarkdownStyleSheet(
                        p: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ),
                )
              else
                const Center(child: CircularProgressIndicator()),
            ],
          ),
        ),
      ),
    );
  }
}
