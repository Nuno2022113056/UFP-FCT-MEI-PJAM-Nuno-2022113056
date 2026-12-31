import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileStore extends ChangeNotifier {
  final SharedPreferences _prefs;

  ProfileStore(this._prefs);

  String get name => _prefs.getString('name') ?? '';
  String get email => _prefs.getString('email') ?? '';
  String get bio => _prefs.getString('bio') ?? '';
  String? get favoriteGenre => _prefs.getString('favoriteGenre');
  bool get isDark => _prefs.getBool('isDark') ?? true;
  bool get showTrending => _prefs.getBool('showTrending') ?? true;
  bool get showNowPlaying => _prefs.getBool('showNowPlaying') ?? true;
  bool get showRatings => _prefs.getBool('showRatings') ?? true;

  Future<void> setDark(bool value) async {
    await _prefs.setBool('isDark', value);
    notifyListeners();
  }

  Future<void> save({
    required String name,
    required String email,
    required String bio,
    required String? favoriteGenre,
    required bool showTrending,
    required bool showNowPlaying,
    required bool showRatings,
  }) async {
    await _prefs.setString('name', name);
    await _prefs.setString('email', email);
    await _prefs.setString('bio', bio);
    if (favoriteGenre != null) {
      await _prefs.setString('favoriteGenre', favoriteGenre);
    }
    await _prefs.setBool('showTrending', showTrending);
    await _prefs.setBool('showNowPlaying', showNowPlaying);
    await _prefs.setBool('showRatings', showRatings);
    notifyListeners();
  }
}
