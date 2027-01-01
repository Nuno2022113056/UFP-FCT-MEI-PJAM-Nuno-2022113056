import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Estado partilhado: o perfil e as preferências do utilizador.
class ProfileStore extends ChangeNotifier {
  String name = '';
  String email = '';
  String bio = '';
  String? favoriteGenre;
  bool isDark = true;
  bool showTrending = true;
  bool showNowPlaying = true;
  bool showRatings = true;

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString('name') ?? '';
    email = prefs.getString('email') ?? '';
    bio = prefs.getString('bio') ?? '';
    favoriteGenre = prefs.getString('favoriteGenre');
    isDark = prefs.getBool('isDark') ?? true;
    showTrending = prefs.getBool('showTrending') ?? true;
    showNowPlaying = prefs.getBool('showNowPlaying') ?? true;
    showRatings = prefs.getBool('showRatings') ?? true;
    notifyListeners();
  }

  /// Guarda os valores atuais e avisa os ecrãs.
  Future<void> saveData() async {
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setString('bio', bio);
    if (favoriteGenre != null) {
      await prefs.setString('favoriteGenre', favoriteGenre!);
    }
    await prefs.setBool('isDark', isDark);
    await prefs.setBool('showTrending', showTrending);
    await prefs.setBool('showNowPlaying', showNowPlaying);
    await prefs.setBool('showRatings', showRatings);
  }

  Future<void> setDark(bool value) async {
    isDark = value;
    await saveData();
  }
}
