import 'package:material_ui/material_ui.dart';

import '../services/awareness/awareness_service.dart';
import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';

/// Displays democratic awareness articles, responsible voting principles,
/// and illustrated educational guides.
class EducationalAwarenessScreen extends StatelessWidget {
  const EducationalAwarenessScreen({super.key});

  void _openArticle(BuildContext context, AwarenessArticle article) {
    final theme = Theme.of(context);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(article.title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${article.category} • ${article.readTime}',
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary),
              ),
              const SizedBox(height: 12),
              Text(article.content, style: theme.textTheme.bodyLarge),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Educational Awareness')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Democratic Awareness Articles', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              ...AwarenessService.articles.map(
                (article) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: AppCard(
                    onTap: () => _openArticle(context, article),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(article.illustration, color: primary, size: 30),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${article.category} • ${article.readTime}',
                                style: theme.textTheme.bodySmall?.copyWith(color: primary),
                              ),
                              const SizedBox(height: 4),
                              Text(article.title, style: theme.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(article.summary, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Text('Responsible Voting Guide', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: AwarenessService.responsibleVotingPrinciples
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle_outline, size: 18, color: primary),
                              const SizedBox(width: 10),
                              Expanded(child: Text(item, style: theme.textTheme.bodyMedium)),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
