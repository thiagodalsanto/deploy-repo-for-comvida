import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/src/diary_entries_repository.dart';
import 'package:bable2_data_repository/src/faq_repository.dart';
import 'package:bable2_data_repository/src/gallery_entries_repository.dart';
import 'package:bable2_data_repository/src/glossary_repository.dart';
import 'package:bable2_data_repository/src/goals_repository.dart';
import 'package:bable2_data_repository/src/links_repository.dart';
import 'package:bable2_data_repository/src/progress_overview_repository.dart';
import 'package:bable2_data_repository/src/reminders_repository.dart';
import 'package:bable2_data_repository/src/testimonials_repository.dart';
import 'package:bable2_data_repository/src/users_repository.dart';

class Bable2Repository {
  Bable2Repository({
    ProgressOverviewApi? progressOverviewApi,
    DiaryEntriesApi? diaryEntriesApi,
    GoalsApi? goalsApi,
    RemindersApi? remindersApi,
    UsersApi? usersApi,
    GalleryEntriesApi? galleryEntriesApi,
    GlossaryApi? glossaryApi,
    FaqApi? faqApi,
    TestimonialsApi? testimonialsApi,
    LinksApi? linksApi,
  })  : progressOverview = progressOverviewApi != null
            ? ProgressOverviewRepository(
                progressOverviewApi: progressOverviewApi,
              )
            : null,
        diaryEntries = diaryEntriesApi != null
            ? DiaryEntriesRepository(diaryEntriesApi: diaryEntriesApi)
            : null,
        goals = goalsApi != null ? GoalsRepository(goalsApi: goalsApi) : null,
        reminders = remindersApi != null
            ? RemindersRepository(remindersApi: remindersApi)
            : null,
        users = usersApi != null ? UsersRepository(usersApi: usersApi) : null,
        galleryEntries = galleryEntriesApi != null
            ? GalleryEntriesRepository(galleryEntriesApi: galleryEntriesApi)
            : null,
        glossary = glossaryApi != null
            ? GlossaryRepository(glossaryApi: glossaryApi)
            : null,
        faq = faqApi != null ? FaqRepository(faqApi: faqApi) : null,
        testimonials = testimonialsApi != null
            ? TestimonialsRepository(testimonialsApi: testimonialsApi)
            : null,
        links = linksApi != null ? LinksRepository(linksApi: linksApi) : null;

  final ProgressOverviewRepository? progressOverview;
  final DiaryEntriesRepository? diaryEntries;
  final GoalsRepository? goals;
  final RemindersRepository? reminders;
  final UsersRepository? users;
  final GalleryEntriesRepository? galleryEntries;
  final GlossaryRepository? glossary;
  final FaqRepository? faq;
  final TestimonialsRepository? testimonials;
  final LinksRepository? links;
}
