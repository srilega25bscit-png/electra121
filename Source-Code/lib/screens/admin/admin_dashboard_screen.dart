import 'package:material_ui/material_ui.dart';

import '../../services/admin/admin_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/responsive_layout.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _service = AdminService();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  String _selectedType = 'fact';
  List<AdminContentItem> _items = [];

  static const Map<String, String> _types = {
    'fact': 'Fact',
    'article': 'Article',
    'announcement': 'Announcement',
    'voter_info': 'Voter Info',
  };

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await _service.loadContent();
    if (!mounted) return;
    setState(() => _items = loaded);
  }

  Future<void> _addItem() async {
    if (_titleController.text.trim().isEmpty || _bodyController.text.trim().isEmpty) return;
    final item = AdminContentItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: _selectedType,
      title: _titleController.text.trim(),
      body: _bodyController.text.trim(),
    );
    final updated = await _service.addContent(item);
    _titleController.clear();
    _bodyController.clear();
    if (!mounted) return;
    setState(() => _items = updated);
  }

  Future<void> _deleteItem(String id) async {
    final updated = await _service.deleteContent(id);
    if (!mounted) return;
    setState(() => _items = updated);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Content Manager'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await _service.logout();
              if (!context.mounted) return;
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Publish New Content', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _selectedType,
                      decoration: const InputDecoration(labelText: 'Content Type'),
                      items: _types.entries
                          .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                          .toList(),
                      onChanged: (v) => setState(() => _selectedType = v ?? 'fact'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(labelText: 'Title'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _bodyController,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: 'Description / Content'),
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(label: 'Publish Content', icon: Icons.publish_rounded, onPressed: _addItem),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Text('Managed Content (${_items.length})', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              ..._items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _types[item.type] ?? item.type,
                                style: theme.textTheme.bodySmall?.copyWith(color: primary),
                              ),
                              const SizedBox(height: 2),
                              Text(item.title, style: theme.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(item.body, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                          onPressed: () => _deleteItem(item.id),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
