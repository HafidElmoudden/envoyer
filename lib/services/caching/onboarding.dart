import 'package:shared_preferences/shared_preferences.dart';


class OnboardingService {
  static const onBoardingKey = "onboarding_complete";
  static SharedPreferences? prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }
  
  static Future<void> setOnboardingCompleted() async {
    prefs?.setBool(onBoardingKey, true);
  }

  static bool isOnboardingCompleted() {
    return prefs?.getBool(onBoardingKey) ?? false;
  } 
}