import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/stat_tile.dart';

class _StatusLink {
  final String title;
  final String description;
  final String url;

  const _StatusLink({
    required this.title,
    required this.description,
    required this.url,
  });
}

/// Displays Voter ID (EPIC) information, application guidance,
/// correction procedures, and official status-checking links.
class VoterIdScreen extends StatelessWidget {
  const VoterIdScreen({super.key});

  static const List<_StatusLink> _statusLinks = [
    _StatusLink(
      title: 'Track Application Status',
      description: 'Check Form 6 / Form 8 processing using your Reference ID',
      url: 'https://voters.eci.gov.in',
    ),
    _StatusLink(
      title: 'Search Name in Electoral Roll',
      description: 'Verify your EPIC number, polling station, and constituency',
      url: 'https://electoralsearch.eci.gov.in',
    ),
  ];

  Future<void> _copyUrl(BuildContext context, _StatusLink link) async {
    await Clipboard.setData(ClipboardData(text: link.url));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${link.url} to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Voter ID (EPIC)')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Overview
              AppCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(Icons.badge_rounded, color: primary, size: 30),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Electors Photo Identity Card', style: theme.textTheme.titleLarge),
                          const SizedBox(height: 4),
                          Text(
                            'Your official Voter ID (EPIC) proves your identity and registration at your designated polling booth. You can also carry the digital e-EPIC PDF.',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Application Guidance
              Text('Application Guidance', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              const StatTile(
                icon: Icons.person_add_alt_1_outlined,
                title: 'Form 6 — New Voter Registration',
                value: 'First-Time Voters',
                subtitle: 'Submit online with photo, age proof, and address proof',
              ),
              const SizedBox(height: 10),
              const StatTile(
                icon: Icons.flight_takeoff_outlined,
                title: 'Form 6A — Overseas Voters',
                value: 'NRI / Overseas Citizens',
                subtitle: 'Register using passport details and overseas address',
              ),
              const SizedBox(height: 24),

              // Correction Procedures
              Text('Correction & Update Procedures', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Form 8 — Corrections & Transfers', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    const _BulletRow(text: 'Update name, date of birth, gender, or photograph'),
                    const _BulletRow(text: 'Shift residence within or outside your constituency'),
                    const _BulletRow(text: 'Request a replacement EPIC for lost or damaged cards'),
                    const _BulletRow(text: 'Link mobile number for instant e-EPIC download'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Official Status-Checking Links
              Text('Official Status-Checking Links', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              ..._statusLinks.map(
                (link) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    onTap: () => _copyUrl(context, link),
                    child: Row(
                      children: [
                        Icon(Icons.link_rounded, color: primary),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(link.title, style: theme.textTheme.titleMedium),
                              Text(link.description, style: theme.textTheme.bodyMedium),
                              const SizedBox(height: 2),
                              Text(
                                link.url,
                                style: theme.textTheme.bodySmall?.copyWith(color: primary),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.copy_rounded, size: 18),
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

class _BulletRow extends StatelessWidget {
  final String text;
  const _BulletRow({required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_outline, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
