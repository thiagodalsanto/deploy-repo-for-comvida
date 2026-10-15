import 'package:shared_preferences/shared_preferences.dart';

class PreferencesRepository {
  PreferencesRepository({required SharedPreferences sharedPreferences})
      : _sharedPreferences = sharedPreferences,
        onboardingCompleted =
            sharedPreferences.getBool(_onboardingCompletedKey) ?? false;

  static const _onboardingCompletedKey = 'onboarding_completed';

  final SharedPreferences _sharedPreferences;
  bool onboardingCompleted;

  Future<void> completeOnboarding() async {
    onboardingCompleted = true;
    await _sharedPreferences.setBool(_onboardingCompletedKey, true);
  }
}
