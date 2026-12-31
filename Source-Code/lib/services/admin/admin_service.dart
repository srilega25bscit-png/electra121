import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AdminContentItem {
  final String id;
  final String type; // 'fact', 'article', 'announcement', 'voter_info'
  final String title;
  final String body;

  const AdminContentItem({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'title': title,
        'body': body,
      };

  factory AdminContentItem.fromJson(Map<String, dynamic> json) => AdminContentItem(
        id: json['id'] as String? ?? '',
        type: json['type'] as String? ?? 'fact',
        title: json['title'] as String? ?? '',
        body: json['body'] as String? ?? '',
      );
}

/// Handles secure admin authentication and content management for
/// facts, articles, announcements, and voter information.
class AdminService {
  static const String _adminSessionKey = 'electra_admin_logged_in';
  static const String _contentKey = 'electra_admin_content';

  static const String _defaultAdminEmail = 'admin@electra.app';
  static const String _defaultAdminPass = 'Electra@2026';

  Future<bool> login(String email, String password) async {
    final valid = email.trim().toLowerCase() == _defaultAdminEmail && password == _defaultAdminPass;
    if (valid) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_adminSessionKey, true);
    }
    return valid;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_adminSessionKey, false);
  }

  Future<List<AdminContentItem>> loadContent() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_contentKey);
    if (raw == null) {
      return const [
        AdminContentItem(
          id: 'c1',
          type: 'fact',
          title: 'Secret Ballot Protection',
          body: 'Your vote is completely private and cannot be traced back to you.',
        ),
        AdminContentItem(
          id: 'c2',
          type: 'announcement',
          title: 'Electoral Roll Revision',
          body: 'Verify your voter details before the upcoming revision deadline.',
        ),
      ];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => AdminContentItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<AdminContentItem>> addContent(AdminContentItem item) async {
    final list = await loadContent();
    final updated = [item, ...list];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_contentKey, jsonEncode(updated.map((e) => e.toJson()).toList()));
    return updated;
  }

  Future<List<AdminContentItem>> deleteContent(String id) async {
    final list = await loadContent();
    final updated = list.where((e) => e.id != id).toList();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_contentKey, jsonEncode(updated.map((e) => e.toJson()).toList()));
    return updated;
  }
}
