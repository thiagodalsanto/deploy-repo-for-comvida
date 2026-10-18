import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/testimonials/testimonials.dart';
import 'package:bable2_tracking_app/features/testimonials/testimonials_details/cubit/testimonials_actions_cubit.dart';
import 'package:bable2_tracking_app/features/testimonials/utils/testimonial_media.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/repositories/repositories.dart';
import 'package:bable2_tracking_app/utils/utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';

class TestimonialsDetailsPage extends StatelessWidget {
  const TestimonialsDetailsPage({required this.testimonialId, super.key});

  final String testimonialId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TestimonialsDetailsCubit(
            bable2Repository: context.read<Bable2Repository>(),
          )..fetchData(testimonialId),
        ),
        BlocProvider(
          create: (context) => TestimonialsActionsCubit(
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
      ],
      child: const TestimonialsDetailsView(),
    );
  }
}

class TestimonialsDetailsView extends StatefulWidget {
  const TestimonialsDetailsView({super.key});

  @override
  State<TestimonialsDetailsView> createState() =>
      _TestimonialsDetailsViewState();
}

class _TestimonialsDetailsViewState extends State<TestimonialsDetailsView> {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  AudioPlayer? _audioPlayer;
  bool _videoAttempted = false;

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    _audioPlayer?.dispose();

    super.dispose();
  }

  Future<void> _loadVideo(String filename) async {
    if (_videoAttempted) return;
    _videoAttempted = true;

    try {
      if (kIsWeb) {
        _videoPlayerController = VideoPlayerController.networkUrl(
          Uri.parse(testimonialMediaUrl(context, filename)),
        );
      } else {
        final mediaFile = await testimonialMediaFile(context, filename);
        if (!mounted) return;
        _videoPlayerController = VideoPlayerController.file(mediaFile);
      }
      await _videoPlayerController!.initialize();
      if (!mounted) {
        await _videoPlayerController!.dispose();
        _videoPlayerController = null;
        return;
      }

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
      );

      setState(() {});
    } catch (e) {
      log(e.toString());
      await _videoPlayerController?.dispose();
      _videoPlayerController = null;

      if (!mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(context.l10n.errorCouldNotLoadVideo),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    }
  }

  Future<void> _loadAudio(String filename) async {
    if (_audioPlayer != null) return;

    try {
      _audioPlayer = AudioPlayer();
      if (kIsWeb) {
        await _audioPlayer?.setSourceUrl(
          testimonialMediaUrl(context, filename),
        );
      } else {
        final mediaFile = await testimonialMediaFile(context, filename);
        if (!mounted) return;
        await _audioPlayer?.setSourceDeviceFile(mediaFile.path);
      }

      if (!mounted) {
        await _audioPlayer?.dispose();
        _audioPlayer = null;
        return;
      }

      setState(() {});
    } catch (e) {
      log(e.toString());

      if (!mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(context.l10n.errorCouldNotLoadAudio),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    }
  }

  Future<void> _playAudio() async {
    if (_audioPlayer == null) return;

    await _audioPlayer?.seek(Duration.zero);
    await _audioPlayer?.resume();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.testimonials
    //         : UIDarkTheme.diary;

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
          actions: [
            BlocBuilder<TestimonialsDetailsCubit, TestimonialsDetailsState>(
              builder: (context, detailsState) =>
                  BlocBuilder<
                    TestimonialsActionsCubit,
                    TestimonialsActionsState
                  >(
                    builder: (context, actionState) {
                      if (detailsState is! TestimonialsDetailsLoaded) {
                        return const SizedBox.shrink();
                      }
                      final testimonial = detailsState.data!;

                      var isFavorite = testimonial.isFavorite ?? false;

                      if (actionState is TestimonialsActionsFavoriteSuccess) {
                        isFavorite = true;
                      }
                      if (actionState is TestimonialsActionsUnfavoriteSuccess) {
                        isFavorite = false;
                      }

                      if (isFavorite) {
                        return AssistiveUIIconButton(
                          icon: Icons.star,
                          onPressed: () => context
                              .read<TestimonialsActionsCubit>()
                              .unfavorite(testimonial.id),
                          iconColor: Colors.yellow.shade600,
                          color: Colors.transparent,
                          size: const Size(48, 48),
                          iconSize: 32,
                        );
                      } else {
                        return AssistiveUIIconButton(
                          icon: Icons.star_border,
                          onPressed: () => context
                              .read<TestimonialsActionsCubit>()
                              .favorite(testimonial.id),
                          iconColor: Theme.of(context).colorScheme.onSurface,
                          color: Colors.transparent,
                          size: const Size(48, 48),
                          iconSize: 32,
                        );
                      }
                    },
                  ),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(
          child: BlocConsumer<TestimonialsDetailsCubit, TestimonialsDetailsState>(
            listener: (context, state) {
              if (state is TestimonialsDetailsError) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.errorUnknown),
                      backgroundColor: Theme.of(context).colorScheme.error,
                    ),
                  );

                Navigator.of(context).maybePop();
              }
            },
            builder: (context, state) {
              if (state is TestimonialsDetailsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is TestimonialsDetailsLoaded) {
                final testimonial = state.data!;

                if (testimonial.video != null) {
                  _loadVideo(testimonial.video!.filename);
                }
                if (testimonial.audio != null) {
                  _loadAudio(testimonial.audio!.filename);
                }

                return Column(
                  children: [
                    HeaderText(title: l10n.testimonialsTitle),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(
                          bottom: 88,
                          left: 16,
                          right: 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_chewieController != null &&
                                _chewieController!
                                    .videoPlayerController
                                    .value
                                    .isInitialized)
                              Material(
                                elevation: 1,
                                child: AspectRatio(
                                  aspectRatio: _chewieController!
                                      .videoPlayerController
                                      .value
                                      .aspectRatio,
                                  child: Chewie(controller: _chewieController!),
                                ),
                              )
                            else
                              Material(
                                elevation: 1,
                                child: TestimonialMediaImage(
                                  filename: testimonial.cover.filename,
                                  height: 400,
                                ),
                              ),
                            const SizedBox(height: 16),
                            if (_audioPlayer != null) ...[
                              FilledButton.icon(
                                onPressed: _playAudio,
                                icon: const Icon(Icons.volume_up),
                                label: Text(l10n.testimonialsListenHistory),
                              ),
                              const SizedBox(height: 16),
                            ],
                            Text(
                              testimonial.age == null
                                  ? testimonial.name
                                  : '${testimonial.name}, ${testimonial.age}',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            MarkdownPreview(
                              data: testimonial.testimonial,
                              apiEndpoint: context
                                  .read<EnvironmentRepository>()
                                  .apiEndpoint,
                              onTapLink: (text, href, title) =>
                                  openMarkdownLink(context, href),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
