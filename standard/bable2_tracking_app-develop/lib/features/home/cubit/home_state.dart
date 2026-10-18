part of 'home_cubit.dart';

@immutable
abstract class HomeState extends Equatable {
  const HomeState({
    required this.index,
    required this.location,
    required this.lightTheme,
    // required this.darkTheme,
  });

  final int index;
  final String location;
  final ThemeData lightTheme;
  // final ThemeData darkTheme;

  @override
  List<Object?> get props => [
        index,
        location,
        lightTheme,
        // darkTheme,
      ];
}

@immutable
class HomeProgress extends HomeState {
  HomeProgress()
      : super(
          index: HomeTabs.progress.index,
          location: RouterRoutes.progressOverview(),
          lightTheme: UILightTheme.main,
          // darkTheme: UIDarkTheme.main,
        );
}

@immutable
class HomeGoals extends HomeState {
  HomeGoals()
      : super(
          index: HomeTabs.goals.index,
          location: RouterRoutes.goalsList(),
          lightTheme: UILightTheme.goals,
          // darkTheme: UIDarkTheme.goals,
        );
}

@immutable
class HomeDiary extends HomeState {
  HomeDiary()
      : super(
          index: HomeTabs.diary.index,
          location: RouterRoutes.diaryEntriesList(),
          lightTheme: UILightTheme.diary,
          // darkTheme: UIDarkTheme.diary,
        );
}

@immutable
class HomeReminders extends HomeState {
  HomeReminders()
      : super(
          index: HomeTabs.reminders.index,
          location: RouterRoutes.remindersList(),
          lightTheme: UILightTheme.reminders,
          // darkTheme: UIDarkTheme.reminders,
        );
}
