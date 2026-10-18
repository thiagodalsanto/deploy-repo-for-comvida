import 'package:bable2_tracking_app/router/locations/locations.dart';
import 'package:beamer/beamer.dart';

class RouterLocations {
  static BeamerLocationBuilder get builder {
    return BeamerLocationBuilder(
      beamLocations: [
        LoginLocation(),
        OnboardingLocation(),
        ProgressLocation(),
        GoalsLocation(),
        DiaryLocation(),
        RemindersLocation(),
        TestimonialsLocation(),
        GlossaryLocation(),
        FaqLocation(),
        LinksLocation(),
        UserProfileLocation(),
        PrivacyLocation(),
        SettingsLocation(),
        AboutLocation(),
        CaregiverHomeLocation(),
      ],
    );
  }
}
