import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthUser {
  final String name;
  final String email;
  final bool isVerified;

  const AuthUser({
    required this.name,
    required this.email,
    required this.isVerified,
  });

  AuthUser copyWith({String? name, String? email, bool? isVerified}) {
    return AuthUser(
      name: name ?? this.name,
      email: email ?? this.email,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'isVerified': isVerified,
      };

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        name: json['name'] as String? ?? '',
        email: json['email'] as String? ?? '',
        isVerified: json['isVerified'] as bool? ?? false,
      );
}

class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => message;
}

/// Handles registration, login, email verification, password reset, and logout.
class AuthService {
  static const String _userKey = 'electra_auth_user';
  static const String _passwordKey = 'electra_auth_password';
  static const String _loggedInKey = 'electra_is_logged_in';

  Future<AuthUser?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(_loggedInKey) ?? false;
    if (!isLoggedIn) return null;

    final raw = prefs.getString(_userKey);
    if (raw == null) return null;
    return AuthUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<AuthUser> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final user = AuthUser(name: name.trim(), email: email.trim().toLowerCase(), isVerified: false);

    await prefs.setString(_userKey, jsonEncode(user.toJson()));
    await prefs.setString(_passwordKey, base64Encode(utf8.encode(password)));
    await prefs.setBool(_loggedInKey, true);
    return user;
  }

  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final rawUser = prefs.getString(_userKey);
    final storedPassword = prefs.getString(_passwordKey);

    if (rawUser == null || storedPassword == null) {
      throw const AuthException('No account found. Please register first.');
    }

    final user = AuthUser.fromJson(jsonDecode(rawUser) as Map<String, dynamic>);
    final encodedInput = base64Encode(utf8.encode(password));

    if (user.email != email.trim().toLowerCase() || storedPassword != encodedInput) {
      throw const AuthException('Invalid email or password.');
    }

    await prefs.setBool(_loggedInKey, true);
    return user;
  }

  Future<void> sendVerificationEmail(String email) async {
    // Hook for remote email verification API / Firebase Auth.
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }

  Future<AuthUser> verifyEmail(String code) async {
    if (code.trim().length < 4) {
      throw const AuthException('Please enter a valid verification code.');
    }
    final prefs = await SharedPreferences.getInstance();
    final rawUser = prefs.getString(_userKey);
    if (rawUser == null) {
      throw const AuthException('Session expired. Please register again.');
    }

    final updated = AuthUser.fromJson(jsonDecode(rawUser) as Map<String, dynamic>).copyWith(
      isVerified: true,
    );
    await prefs.setString(_userKey, jsonEncode(updated.toJson()));
    return updated;
  }

  Future<void> resetPassword(String email) async {
    if (email.trim().isEmpty || !email.contains('@')) {
      throw const AuthException('Please enter a valid email address.');
    }
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
  }
}
