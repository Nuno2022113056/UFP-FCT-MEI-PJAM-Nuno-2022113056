import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pjam_movie_tracker/state/library_store.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';
import 'package:pjam_movie_tracker/ui/pages/welcome_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LibraryStore(prefs)),
        ChangeNotifierProvider(create: (_) => ProfileStore(prefs)),
      ],
      child: const MovieTrackerApp(),
    ),
  );
}

class MovieTrackerApp extends StatelessWidget {
  const MovieTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ProfileStore>().isDark;

    return MaterialApp(
      title: 'PJAM Movie Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: const WelcomePage(),
    );
  }
}
