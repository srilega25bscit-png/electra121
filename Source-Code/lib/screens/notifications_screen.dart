import 'package:material_ui/material_ui.dart';

import '../../services/notifications/notification_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/responsive_layout.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _service = NotificationService();
  late List<AppNotification> _notifications;
  NotificationPreferences _prefs = const NotificationPreferences();
  NotificationCategory? _selectedFilter;

  @override
  void initState() {
    super.initState();
    _notifications = _service.getDefaultNotifications();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final loaded = await _service.loadPreferences();
    if (!mounted) return;
    setState(() => _prefs = loaded);
  }

  void _updatePrefs(NotificationPreferences updated) {
    setState(() => _prefs = updated);
    _service.savePreferences(updated);
  }

  IconData _iconFor(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.announcement:
        return Icons.campaign_rounded;
      case NotificationCategory.reminder:
        return Icons.event_note_rounded;
      case NotificationCategory.update:
        return Icons.notifications_active_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    final filtered = _selectedFilter == null
        ? _notifications
        : _notifications.where((n) => n.category == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications & Updates')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filter Chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('All'),
                    selected: _selectedFilter == null,
                    onSelected: (_) => setState(() => _selectedFilter = null),
                  ),
                  ChoiceChip(
                    label: const Text('Announcements'),
                    selected: _selectedFilter == NotificationCategory.announcement,
                    onSelected: (_) => setState(() => _selectedFilter = NotificationCategory.announcement),
                  ),
                  ChoiceChip(
                    label: const Text('Reminders'),
                    selected: _selectedFilter == NotificationCategory.reminder,
                    onSelected: (_) => setState(() => _selectedFilter = NotificationCategory.reminder),
                  ),
                  ChoiceChip(
                    label: const Text('Updates'),
                    selected: _selectedFilter == NotificationCategory.update,
                    onSelected: (_) => setState(() => _selectedFilter = NotificationCategory.update),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Notification Feed
              ...filtered.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    onTap: () {
                      setState(() {
                        _notifications = _notifications
                            .map((n) => n.id == item.id ? n.copyWith(isRead: true) : n)
                            .toList();
                      });
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(_iconFor(item.category), color: primary, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(item.title, style: theme.textTheme.titleMedium),
                                  ),
                                  if (!item.isRead)
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: primary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(item.body, style: theme.textTheme.bodyMedium),
                              const SizedBox(height: 4),
                              Text(item.dateLabel, style: theme.textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 24),

              // Notification Preferences
              Text('Notification Preferences', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Election Announcements'),
                      subtitle: const Text('Official dates and schedule alerts'),
                      value: _prefs.announcements,
                      onChanged: (v) => _updatePrefs(_prefs.copyWith(announcements: v)),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Registration Reminders'),
                      subtitle: const Text('Deadlines for Form 6 and roll revisions'),
                      value: _prefs.registrationReminders,
                      onChanged: (v) => _updatePrefs(_prefs.copyWith(registrationReminders: v)),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Important Updates'),
                      subtitle: const Text('e-EPIC, booth changes, and civic notices'),
                      value: _prefs.importantUpdates,
                      onChanged: (v) => _updatePrefs(_prefs.copyWith(importantUpdates: v)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
