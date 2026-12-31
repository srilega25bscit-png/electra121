import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage { en, ta }

/// Provides English and Tamil localized strings and persists the user's choice.
class LocalizationService extends ChangeNotifier {
  static const String _langKey = 'electra_app_language';

  AppLanguage _language = AppLanguage.en;
  AppLanguage get language => _language;
  bool get isTamil => _language == AppLanguage.ta;

  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_langKey);
    _language = code == 'ta' ? AppLanguage.ta : AppLanguage.en;
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage lang) async {
    if (_language == lang) return;
    _language = lang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, lang.name);
    notifyListeners();
  }

  String tr(String key) {
    final map = _language == AppLanguage.ta ? _taStrings : _enStrings;
    return map[key] ?? _enStrings[key] ?? key;
  }

  static const Map<String, String> _enStrings = {
    'app_title': 'Electra',
    'tagline': 'Your Vote, Your Voice',
    'home': 'Home',
    'services': 'Services',
    'updates': 'Updates',
    'guide': 'Guide',
    'profile': 'Profile',
    'search': 'Search',
    'logout': 'Logout',
    'language': 'Language',
    'english': 'English',
    'tamil': 'தமிழ் (Tamil)',
    'voter_hub': 'Electra Voter Hub',
    'explore_services': 'Explore Voter Services',
    'quick_access': 'Quick Access',
    'voter_id': 'Voter ID',
    'polling_booth': 'Polling Booth',
    'election_dates': 'Election Dates',
    'eligibility': 'Eligibility',
    'voter_services': 'Voter Services',
    'important_updates': 'Important Updates',
  };

  static const Map<String, String> _taStrings = {
    'app_title': 'எலெக்ட்ரா',
    'tagline': 'உங்கள் வாக்கு, உங்கள் குரல்',
    'home': 'முகப்பு',
    'services': 'சேவைகள்',
    'updates': 'அறிவிப்புகள்',
    'guide': 'வழிகாட்டி',
    'profile': 'சுயவிவரம்',
    'search': 'தேடல்',
    'logout': 'வெளியேறு',
    'language': 'மொழி',
    'english': 'English',
    'tamil': 'தமிழ் (Tamil)',
    'voter_hub': 'எலெக்ட்ரா வாக்காளர் மையம்',
    'explore_services': 'வாக்காளர் சேவைகளை பார்க்க',
    'quick_access': 'விரைவு அணுகல்',
    'voter_id': 'வாக்காளர் அடையாள அட்டை',
    'polling_booth': 'வாக்குச்சாவடி',
    'election_dates': 'தேர்தல் தேதிகள்',
    'eligibility': 'தகுதி',
    'voter_services': 'வாக்காளர் சேவைகள்',
    'important_updates': 'முக்கிய அறிவிப்புகள்',
  };
}
