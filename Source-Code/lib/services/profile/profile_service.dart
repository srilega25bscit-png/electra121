import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String constituency;
  final int avatarIndex;
  final bool notificationsEnabled;
  final bool emailUpdatesEnabled;

  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.constituency,
    this.avatarIndex = 0,
    this.notificationsEnabled = true,
    this.emailUpdatesEnabled = true,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? constituency,
    int? avatarIndex,
    bool? notificationsEnabled,
    bool? emailUpdatesEnabled,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      constituency: constituency ?? this.constituency,
      avatarIndex: avatarIndex ?? this.avatarIndex,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      emailUpdatesEnabled: emailUpdatesEnabled ?? this.emailUpdatesEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'phone': phone,
        'constituency': constituency,
        'avatarIndex': avatarIndex,
        'notificationsEnabled': notificationsEnabled,
        'emailUpdatesEnabled': emailUpdatesEnabled,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: json['name'] as String? ?? 'Electra Voter',
        email: json['email'] as String? ?? 'voter@electra.app',
        phone: json['phone'] as String? ?? '',
        constituency: json['constituency'] as String? ?? '',
        avatarIndex: json['avatarIndex'] as int? ?? 0,
        notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
        emailUpdatesEnabled: json['emailUpdatesEnabled'] as bool? ?? true,
      );
}

/// Manages persistence for user profile, preferences, and account settings.
class ProfileService {
  static const String _profileKey = 'electra_user_profile';

  Future<UserProfile> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileKey);
    if (raw == null) {
      return const UserProfile(
        name: 'Electra Voter',
        email: 'voter@electra.app',
        phone: '',
        constituency: '',
      );
    }
    return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }
}
