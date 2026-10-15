import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/testimonials/testimonials_list/bloc/testimonials_list_bloc.dart';
import 'package:bable2_tracking_app/features/testimonials/testimonials_list/enums/enums.dart';
import 'package:bable2_tracking_app/features/testimonials/testimonials_list/widgets/testimonial_card.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TestimonialsListPage extends StatelessWidget {
  const TestimonialsListPage({required this.category, super.key});

  final TestimonialCategory category;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TestimonialsListBloc(bable2Repository: context.read<Bable2Repository>(), category: category)
            ..add(TestimonialsListFetchMoreEvent()),
      child: TestimonialsListView(category: category),
    );
  }
}

class TestimonialsListView extends StatelessWidget {
  TestimonialsListView({required this.category, super.key});

  final TestimonialCategory category;

  final LinkedHashSet<TestimonialSummary> _testimonials = LinkedHashSet();
  final ScrollController _scrollController = ScrollController();

  void _openDetailsScreen(BuildContext context, String testimonialId) {
    context.beamToNamed(RouterRoutes.testimonialsDetails(testimonialId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.testimonials
    //         : UIDarkTheme.diary;

    String headerText() {
      if (category == TestimonialCategory.survivor) {
        return l10n.testimonialsSurvivorsHeader;
      } else if (category == TestimonialCategory.caregiver) {
        return l10n.testimonialsCaregiversHeader;
      } else {
        return l10n.testimonialsFavoritesHeader;
      }
    }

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
              HeaderText(title: l10n.testimonialsTitle),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () {
                    final testimonialsListBloc = context.read<TestimonialsListBloc>()
                      ..add(TestimonialsListRefreshEvent());

                    return testimonialsListBloc.stream.firstWhere(
                      (element) => element is! TestimonialsListRefreshing,
                    );
                  },
                  child: BlocConsumer<TestimonialsListBloc, TestimonialsListState>(
                    listener: (context, state) {
                      if (state is TestimonialsListError) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(l10n.errorUnknown),
                              backgroundColor: Theme.of(context).colorScheme.error,
                            ),
                          );
                      }

                      if (state is TestimonialsListLoading || state is TestimonialsListRefreshing) {
                        _testimonials.clear();
                      }
                    },
                    buildWhen: (previous, current) =>
                        current is TestimonialsListLoaded || current is TestimonialsListLoading,
                    builder: (context, state) {
                      if (state is TestimonialsListLoaded) {
                        _testimonials.addAll(state.data);

                        return ListView.separated(
                          controller: _scrollController
                            ..addListener(() {
                              if (listIsBottom(_scrollController)) {
                                context.read<TestimonialsListBloc>().add(
                                  TestimonialsListFetchMoreEvent(),
                                );
                              }
                            }),
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
                          separatorBuilder: (context, index) => const SizedBox(height: 8),
                          itemCount: _testimonials.length + 1,
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16, left: 16, bottom: 8),
                                child: Text(
                                  headerText(),
                                  style: Theme.of(context).textTheme.headlineMedium,
                                  textAlign: TextAlign.center,
                                ),
                              );
                            }

                            index -= 1;
                            final testimonial = _testimonials.elementAt(index);

                            return TestimonialCard(
                              name: testimonial.name,
                              age: testimonial.age,
                              summary: testimonial.summary,
                              cover: testimonial.cover,
                              onPressed: () => _openDetailsScreen(context, testimonial.id),
                            );
                          },
                        );
                      }

                      return const Center(child: CircularProgressIndicator());
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
