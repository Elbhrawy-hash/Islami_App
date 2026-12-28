import 'package:flutter/material.dart';
import 'package:islami_app/provider/most_recant_provider.dart';
import 'package:islami_app/ui/home_screeen/home_scren.dart';
import 'package:islami_app/ui/onbording_screens/onbording_Screen.dart';
import 'package:islami_app/utils/app_route.dart';
import 'package:islami_app/utils/app_theme.dart';
import 'package:islami_app/utils/sheard_prefrence.dart';
import 'package:provider/provider.dart';

import 'ui/home_screeen/tabes/quran_tabe/sure_detiels/sure_detiels.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefs.init(); // ده اللي كان ناقص

  runApp(
    ChangeNotifierProvider(
      create: (context) => MostRecantProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SharedPrefs.getBool(SharedPreferenceKeys.onboardingSeen)
          ? AppRoute.homeRouteName
          : AppRoute.onbordingRouteName,
      routes: {
        AppRoute.homeRouteName: (context) => HomeScren(),
        AppRoute.onbordingRouteName: (context) => OnboardingScreen(),
        AppRoute.sureDtielsRouteName: (context) => SureDetiels(),
      },
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}