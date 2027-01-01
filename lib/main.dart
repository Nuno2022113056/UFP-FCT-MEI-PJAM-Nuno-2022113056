import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:pjam_movie_tracker/state/library_store.dart';
import 'package:pjam_movie_tracker/state/profile_store.dart';
import 'package:pjam_movie_tracker/ui/app_theme.dart';
import 'package:pjam_movie_tracker/ui/pages/welcome_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // No telemóvel o SQLite já existe. No browser é preciso indicar outra versão.
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  final profile = ProfileStore();
  await profile.loadData();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => profile),
        ChangeNotifierProvider(
          create: (context) => LibraryStore()..loadMovies(),
        ),
      ],
      child: const MovieTrackerApp(),
    ),
  );
}

class MovieTrackerApp extends StatelessWidget {
  const MovieTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileStore>(
      builder: (context, profile, child) {
        return MaterialApp(
          title: 'MovieManager',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: profile.isDark ? ThemeMode.dark : ThemeMode.light,
          home: const WelcomePage(),
        );
      },
    );
  }
}
