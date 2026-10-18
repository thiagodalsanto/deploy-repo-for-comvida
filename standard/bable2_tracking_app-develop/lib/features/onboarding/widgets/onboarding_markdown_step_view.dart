import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:video_player/video_player.dart';

class OnboardingMarkdownStepView extends StatefulWidget {
  const OnboardingMarkdownStepView({
    required this.title,
    required this.markdownAsset,
    super.key,
    this.videoAsset,
    this.externalResourceTitle,
    this.externalResourceAsset,
  });

  final String markdownAsset;
  final String title;
  final String? videoAsset;
  final String? externalResourceTitle;
  final String? externalResourceAsset;

  @override
  State<OnboardingMarkdownStepView> createState() => _OnboardingMarkdownStepViewState();
}

class _OnboardingMarkdownStepViewState extends State<OnboardingMarkdownStepView> {
  bool _contentReady = false;

  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  late String _markdownText;
  String? _externalResourceUrl;

  @override
  void initState() {
    super.initState();

    _loadContent();
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoPlayerController?.dispose();

    super.dispose();
  }

  Future<void> _loadContent() async {
    final futures = <Future<dynamic>>[_loadMarkdown(widget.markdownAsset)];

    if (widget.videoAsset != null) {
      futures.add(_loadVideo(widget.videoAsset!));
    }

    if (widget.externalResourceAsset != null) {
      futures.add(_loadExternalResource(widget.externalResourceAsset!));
    }

    try {
      await Future.wait(futures);
    } catch (_) {
      if (!context.mounted) return;

      final l10n = context.l10n;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: Theme.of(context).colorScheme.error,
            content: Text(l10n.errorCouldNotOpenExternalResource),
          ),
        );
    }

    setState(() {
      _contentReady = true;
    });
  }

  Future<void> _loadMarkdown(String assetPath) async {
    _markdownText = await DefaultAssetBundle.of(context).loadString(assetPath);
  }

  Future<void> _loadVideo(String assetPath) async {
    _videoPlayerController = VideoPlayerController.asset(assetPath);
    if (_videoPlayerController == null) return;

    await _videoPlayerController!.initialize();
    _chewieController = ChewieController(videoPlayerController: _videoPlayerController!);
  }

  Future<void> _loadExternalResource(String assetPath) async {
    _externalResourceUrl = await DefaultAssetBundle.of(context).loadString(assetPath);
  }

  Widget _buildContent(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 16),
        if (_chewieController != null &&
            _chewieController!.videoPlayerController.value.isInitialized) ...[
          AspectRatio(
            aspectRatio: _chewieController!.videoPlayerController.value.aspectRatio,
            child: Chewie(controller: _chewieController!),
          ),
          const SizedBox(height: 16),
        ],
        if (_externalResourceUrl != null) ...[
          SizedBox(
            width: 240,
            height: 56,
            child: TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.primary),
              onPressed: () => openUrl(
                context: context,
                url: _externalResourceUrl!,
                errorColor: Theme.of(context).colorScheme.error,
                errorText: l10n.errorCouldNotOpenExternalResource,
              ),
              icon: const Icon(Icons.library_books),
              label: Text(
                widget.externalResourceTitle ?? l10n.labelOpenExternalResource,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        MarkdownBody(
          data: _markdownText,
          styleSheet: MarkdownStyleSheet(
            p: Theme.of(context).textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          pinned: true,
          expandedHeight: 200,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              widget.title,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
            centerTitle: true,
          ),
        ),
      ],
      body: SafeArea(
        top: false,
        minimum: const EdgeInsets.symmetric(horizontal: 16),
        child: _contentReady ? _buildContent(context) : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
