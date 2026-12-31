import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

enum NotificationCategory { announcement, reminder, update }

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String dateLabel;
  final NotificationCategory category;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.dateLabel,
    required this.category,
    this.isRead = false,
  });

  AppNotification copyWith({bool? isRead}) => AppNotification(
        id: id,
        title: title,
        body: body,
        dateLabel: dateLabel,
        category: category,
        isRead: isRead ?? this.isRead,
      );
}

class NotificationPreferences {
  final bool announcements;
  final bool registrationReminders;
  final bool importantUpdates;

  const NotificationPreferences({
    this.announcements = true,
    this.registrationReminders = true,
    this.importantUpdates = true,
  });

  NotificationPreferences copyWith({
    bool? announcements,
    bool? registrationReminders,
    bool? importantUpdates,
  }) {
    return NotificationPreferences(
      announcements: announcements ?? this.announcements,
      registrationReminders: registrationReminders ?? this.registrationReminders,
      importantUpdates: importantUpdates ?? this.importantUpdates,
    );
  }

  Map<String, dynamic> toJson() => {
        'announcements': announcements,
        'registrationReminders': registrationReminders,
        'importantUpdates': importantUpdates,
      };

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) => NotificationPreferences(
        announcements: json['announcements'] as bool? ?? true,
        registrationReminders: json['registrationReminders'] as bool? ?? true,
        importantUpdates: json['importantUpdates'] as bool? ?? true,
      );
}

/// Manages election announcements, registration reminders, important updates,
/// and user notification preferences.
class NotificationService {
  static const String _prefsKey = 'electra_notification_prefs';

  List<AppNotification> getDefaultNotifications() => const [
        AppNotification(
          id: '1',
          title: 'General Election Schedule Announced',
          body: 'Check your constituency polling date and booth hours in Election Information.',
          dateLabel: 'Today',
          category: NotificationCategory.announcement,
        ),
        AppNotification(
          id: '2',
          title: 'Voter Registration Deadline Approaching',
          body: 'Submit Form 6 online before the electoral roll revision closes.',
          dateLabel: 'Yesterday',
          category: NotificationCategory.reminder,
        ),
        AppNotification(
          id: '3',
          title: 'e-EPIC Digital Card Now Available',
          body: 'Download your verified digital Voter ID card from the official portal.',
          dateLabel: '2 days ago',
          category: NotificationCategory.update,
        ),
      ];

  Future<NotificationPreferences> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw == null) return const NotificationPreferences();
    return NotificationPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> savePreferences(NotificationPreferences preferences) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode(preferences.toJson()));
  }
}
