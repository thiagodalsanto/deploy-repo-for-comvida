class RouterRoutes {
  /*
   * Base paths 
   */
  static const loginBasePath = 'login';
  static const onboardingBasePath = 'onboarding';
  static const progressBasePath = 'progress';
  static const goalsBasePath = 'goals';
  static const diaryBasePath = 'diary';
  static const remindersBasePath = 'reminders';
  static const testimonialsBasePath = 'testimonials';
  static const glossaryBasePath = 'glossary';
  static const faqBasePath = 'faq';
  static const linksBasePath = 'links';
  static const userProfileBasePath = 'user-profile';
  static const privacyBasePath = 'privacy';
  static const settingsBasePath = 'settings';
  static const aboutBasePath = 'about';
  static const caregiverHomeBasePath = 'caregiver-home';

  /*
   * Routes 
   */

  // Home
  static String home() => progressOverview();

  // Authentication
  static String login() => '/$loginBasePath';
  static String loginForm() => '/$loginBasePath/form';
  static String loginSignUp() => '/$loginBasePath/sign-up';
  static String loginSignUpSurvivor() => '/$loginBasePath/sign-up/survivor';
  static String loginSignUpCaregiver() => '/$loginBasePath/sign-up/caregiver';

  // Onboarding
  static String onboarding() => '/$onboardingBasePath';

  // Progress
  static String progressOverview() => '/$progressBasePath';

  // Goals
  static String goalsList() => '/$goalsBasePath';

  /// Lista de metas aberta já filtrando pelas metas ativas (não concluídas).
  static String goalsListActive() => '/$goalsBasePath?status=active';

  /// Lista de metas aberta já filtrando pelas metas atingidas (concluídas).
  static String goalsListAchieved() => '/$goalsBasePath?status=achieved';
  static String goalCreate() => '/$goalsBasePath/create';
  static String goalDetails(String id) => '/$goalsBasePath/$id';
  static String goalEdit(String id) => '/$goalsBasePath/$id/edit';

  static String goalMotivationsList(String goalId) =>
      '/$goalsBasePath/$goalId/motivations';
  static String goalMotivationCreate(String goalId) =>
      '/$goalsBasePath/$goalId/motivations/create';
  static String goalMotivationDetails(String goalId, String id) =>
      '/$goalsBasePath/$goalId/motivations/$id';
  static String goalMotivationEdit(String goalId, String id) =>
      '/$goalsBasePath/$goalId/motivations/$id/edit';

  static String goalStepsList(String goalId) => '/$goalsBasePath/$goalId/steps';
  static String goalStepCreate(String goalId) =>
      '/$goalsBasePath/$goalId/steps/create';
  static String goalStepDetails(String goalId, String id) =>
      '/$goalsBasePath/$goalId/steps/$id';
  static String goalStepEdit(String goalId, String id) =>
      '/$goalsBasePath/$goalId/steps/$id/edit';

  // Diary
  static String diaryEntriesList() => '/$diaryBasePath';
  static String diaryEntryCreate() => '/$diaryBasePath/create';
  static String diaryEntryDetails(String id) => '/$diaryBasePath/$id';
  static String diaryEntryEdit(String id) => '/$diaryBasePath/$id/edit';

  // Reminders
  static String remindersList() => '/$remindersBasePath';
  static String remindersCreate() => '/$remindersBasePath/create';
  static String remindersDetails(String id) => '/$remindersBasePath/$id';
  static String remindersEdit(String id) => '/$remindersBasePath/$id/edit';

  // Testimonials
  static String testimonialsSurvivorsList() =>
      '/$testimonialsBasePath/survivors';
  static String testimonialsCaregiversList() =>
      '/$testimonialsBasePath/caregivers';
  static String testimonialsFavoritesList() =>
      '/$testimonialsBasePath/favorites';
  static String testimonialsDetails(String id) => '/$testimonialsBasePath/$id';

  // Glossary
  static String glossaryList() => '/$glossaryBasePath';

  // Faq
  static String faqList() => '/$faqBasePath';
  static String faqDetails(String id) => '/$faqBasePath/$id';

  // Links
  static String linksList() => '/$linksBasePath';

  // Profile
  static String userProfile() => '/$userProfileBasePath';

  // Privacy
  static String privacyNote() => '/$privacyBasePath';

  // Privacy
  static String settings() => '/$settingsBasePath';

  // About
  static String about() => '/$aboutBasePath';

  // Caregiver Home
  static String caregiverHome() => '/$caregiverHomeBasePath';
}
