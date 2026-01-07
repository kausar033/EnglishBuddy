import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/localization/localization_provider.dart';
import 'core/storage/preferences_service.dart';
import 'features/onboarding/screens/splash_screen.dart';
import 'features/home/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final prefService = PreferencesService(prefs);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              LocalizationProvider()..setLocale(prefService.getLocale()),
        ),
        Provider.value(value: prefService),
      ],
      child: const SpeakEnglishApp(),
    ),
  );
}

class SpeakEnglishApp extends StatelessWidget {
  const SpeakEnglishApp({super.key});

  @override
  Widget build(BuildContext context) {
    final prefService = context.read<PreferencesService>();

    return MaterialApp(
      title: 'Speak English Without Fear',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: prefService.isFirstTime()
          ? const SplashScreen()
          : const HomeScreen(),
    );
  }
}
