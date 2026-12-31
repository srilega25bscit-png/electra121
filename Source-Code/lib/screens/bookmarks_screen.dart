import 'package:material_ui/material_ui.dart';

import '../services/bookmarks/bookmark_service.dart';
import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';

/// Allows users to save, access, manage, and remove bookmarked voter info.
class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final _service = BookmarkService();
  List<BookmarkItem> _bookmarks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _service.loadBookmarks();
    if (!mounted) return;
    setState(() {
      _bookmarks = items;
      _isLoading = false;
    });
  }

  Future<void> _remove(String id) async {
    final updated = await _service.removeBookmark(id);
    if (!mounted) return;
    setState(() => _bookmarks = updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bookmark removed')),
    );
  }

  Future<void> _clearAll() async {
    final updated = await _service.clearAll();
    if (!mounted) return;
    setState(() => _bookmarks = updated);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Bookmarks'),
        actions: [
          if (_bookmarks.isNotEmpty)
            IconButton(
              tooltip: 'Clear All',
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: _clearAll,
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: ResponsiveContainer(
                maxWidth: 680,
                child: _bookmarks.isEmpty
                    ? AppCard(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Icon(Icons.bookmark_border_rounded, size: 48, color: primary),
                            const SizedBox(height: 12),
                            Text('No Bookmarks Yet', style: theme.textTheme.titleLarge),
                            const SizedBox(height: 6),
                            Text(
                              'Save important voter awareness guides and deadlines here for quick access.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      )
                    : Column(
                        children: _bookmarks.map((item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: AppCard(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.bookmark_rounded, color: primary),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.category,
                                          style: theme.textTheme.bodySmall?.copyWith(color: primary),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(item.title, style: theme.textTheme.titleMedium),
                                        const SizedBox(height: 4),
                                        Text(item.summary, style: theme.textTheme.bodyMedium),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Remove',
                                    icon: const Icon(Icons.close_rounded),
                                    onPressed: () => _remove(item.id),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
              ),
            ),
    );
  }
}
