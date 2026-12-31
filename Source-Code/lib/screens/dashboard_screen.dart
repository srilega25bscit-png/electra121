import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/stat_tile.dart';
import 'election_info_screen.dart';
import 'registration_guide_screen.dart';
import 'voter_eligibility_screen.dart';
import 'voter_id_screen.dart';
import 'voting_process_screen.dart';

/// Modern Electra Home Dashboard with quick-access cards, voter services,
/// and important election updates.
class DashboardScreen extends StatelessWidget {
  final VoidCallback onCalculate;

  const DashboardScreen({super.key, required this.onCalculate});

  void _showInfo(BuildContext context, String title, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title: $message')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.primaryBlue, AppTheme.accentBlue],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.how_to_vote_rounded, color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Electra Voter Hub',
                                style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
                              ),
                              Text(
                                'Your Vote, Your Voice',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppTheme.primaryBlue,
                      ),
                      onPressed: onCalculate,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                      label: const Text('Explore Voter Services'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Quick Access Cards
              Text('Quick Access', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: ResponsiveLayout.isMobile(context) ? 2 : 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: [
                  _QuickAccessCard(
                    icon: Icons.badge_outlined,
                    title: 'Voter ID',
                    subtitle: 'EPIC & status',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => const VoterIdScreen()),
                      );
                    },
                  ),
                  _QuickAccessCard(
                    icon: Icons.location_on_outlined,
                    title: 'Polling Booth',
                    subtitle: 'Voting process',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => const VotingProcessScreen()),
                      );
                    },
                  ),
                  _QuickAccessCard(
                    icon: Icons.event_available_outlined,
                    title: 'Election Dates',
                    subtitle: 'Info & guidelines',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => const ElectionInfoScreen()),
                      );
                    },
                  ),
                  _QuickAccessCard(
                    icon: Icons.verified_user_outlined,
                    title: 'Eligibility',
                    subtitle: 'Check rules',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => const VoterEligibilityScreen()),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Voter Services
              Text('Voter Services', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              StatTile(
                icon: Icons.app_registration_rounded,
                title: 'New Voter Registration',
                value: 'Form 6 • Online',
                subtitle: 'Register as a first-time voter in minutes',
              ),
              const SizedBox(height: 10),
              StatTile(
                icon: Icons.edit_location_alt_outlined,
                title: 'Update Address or Details',
                value: 'Form 8 • Correction',
                subtitle: 'Transfer constituency or fix profile info',
              ),
              const SizedBox(height: 10),
              StatTile(
                icon: Icons.download_for_offline_outlined,
                title: 'Download e-EPIC',
                value: 'Digital Voter Card',
                subtitle: 'Instant PDF download for verified voters',
              ),
              const SizedBox(height: 24),

              // Important Updates
              Text('Important Updates', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              const AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _UpdateRow(
                      icon: Icons.notifications_active_outlined,
                      title: 'Voter Roll Revision Open',
                      detail: 'Verify your name in the electoral roll before the deadline.',
                    ),
                    Divider(height: 20),
                    _UpdateRow(
                      icon: Icons.accessible_forward_rounded,
                      title: 'Accessible Polling Stations',
                      detail: 'Wheelchair and priority assistance available at all booths.',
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

class _QuickAccessCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primary, size: 22),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(subtitle, style: theme.textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ),
    );
  }
}

class _UpdateRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;

  const _UpdateRow({
    required this.icon,
    required this.title,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: theme.colorScheme.primary, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(detail, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
