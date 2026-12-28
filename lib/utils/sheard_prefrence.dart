import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceKeys {
  static const String mostRecently = "most_recent";
  static const String onboardingSeen = "onboarding_seen";
}

class SharedPrefs {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveSuraIndex(int index) async {
    final list = prefs.getStringList(SharedPreferenceKeys.mostRecently) ?? [];

    list.remove('$index'); // لو مش موجود مش هيحصل حاجة
    list.insert(0, '$index');
    if (list.length > 5) list.removeLast();

    await prefs.setStringList(SharedPreferenceKeys.mostRecently, list);
  }

  static Future<void> setBool(String key, bool value) async {
    await prefs.setBool(key, value);
  }

  static bool getBool(String key) => prefs.getBool(key) ?? false;
}