import 'package:material_ui/material_ui.dart';

class AwarenessArticle {
  final String title;
  final String category;
  final String readTime;
  final String summary;
  final String content;
  final IconData illustration;

  const AwarenessArticle({
    required this.title,
    required this.category,
    required this.readTime,
    required this.summary,
    required this.content,
    required this.illustration,
  });
}

/// Provides democratic awareness articles, responsible voting information,
/// and educational guides.
class AwarenessService {
  static const List<AwarenessArticle> articles = [
    AwarenessArticle(
      title: 'Why Every Single Vote Matters',
      category: 'Democratic Awareness',
      readTime: '3 min read',
      summary: 'How individual participation shapes local governance and national policy.',
      content:
          'In a democracy, every vote carries equal weight regardless of background. High voter turnout strengthens accountability, encourages inclusive policies, and ensures elected representatives reflect the true voice of the community.',
      illustration: Icons.how_to_vote_rounded,
    ),
    AwarenessArticle(
      title: 'Responsible & Informed Voting',
      category: 'Responsible Voting',
      readTime: '4 min read',
      summary: 'Evaluate candidates objectively using verified facts and manifestos.',
      content:
          'Responsible voting starts with verifying information from trusted sources. Review candidate track records, compare manifestos, avoid misinformation on social media, and cast your vote freely without inducement.',
      illustration: Icons.psychology_outlined,
    ),
    AwarenessArticle(
      title: 'Understanding Your Electoral Roll',
      category: 'Educational Guide',
      readTime: '2 min read',
      summary: 'Learn how voter rolls are updated and why periodic verification is essential.',
      content:
          'The electoral roll is the official list of eligible voters in each constituency. Checking your name ahead of polling day prevents last-minute surprises and ensures smooth verification at your polling booth.',
      illustration: Icons.menu_book_rounded,
    ),
  ];

  static const List<String> responsibleVotingPrinciples = [
    'Verify your name and polling booth before election day.',
    'Fact-check news and campaign claims from official sources.',
    'Reject bribery, gifts, or coercion of any kind.',
    'Respect polling staff and fellow voters at the station.',
  ];
}
