import 'package:material_ui/material_ui.dart';

import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/stat_tile.dart';

/// Explains election types, the democratic system, voter responsibility,
/// and important election guidelines.
class ElectionInfoScreen extends StatelessWidget {
  const ElectionInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Election Information')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Election Types
              Text('Election Types', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              const StatTile(
                icon: Icons.account_balance_outlined,
                title: 'General (Parliamentary) Elections',
                value: 'National Level',
                subtitle: 'Elects Members of Parliament (MPs) to form the central government',
              ),
              const SizedBox(height: 10),
              const StatTile(
                icon: Icons.location_city_outlined,
                title: 'State Assembly Elections',
                value: 'State Level',
                subtitle: 'Elects Members of the Legislative Assembly (MLAs) for state governance',
              ),
              const SizedBox(height: 10),
              const StatTile(
                icon: Icons.holiday_village_outlined,
                title: 'Local Body Elections',
                value: 'Municipal & Panchayat',
                subtitle: 'Elects local representatives for civic infrastructure and community services',
              ),
              const SizedBox(height: 24),

              // Democratic System
              Text('The Democratic System', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.how_to_vote_rounded, color: primary),
                        const SizedBox(width: 10),
                        Text('Core Democratic Principles', style: theme.textTheme.titleMedium),
                      ],
                    ),
                    const Divider(height: 20),
                    const _InfoBullet(text: 'Universal Adult Suffrage: Every eligible citizen 18+ has one equal vote.'),
                    const _InfoBullet(text: 'Secret Ballot: Your vote is completely private and confidential.'),
                    const _InfoBullet(text: 'Independent Oversight: Elections are conducted by an autonomous Election Commission.'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Voter Responsibility
              Text('Voter Responsibility', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              const AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _InfoBullet(text: 'Verify your name in the electoral roll before polling day.'),
                    _InfoBullet(text: 'Research candidates, track records, and manifestos objectively.'),
                    _InfoBullet(text: 'Vote freely without accepting bribes, gifts, or pressure.'),
                    _InfoBullet(text: 'Encourage family and community members to participate.'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Important Election Guidelines
              Text('Important Election Guidelines', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              const AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _InfoBullet(text: 'Carry your Voter ID (EPIC) or an approved photo ID to the booth.'),
                    _InfoBullet(text: 'Mobile phones and cameras are not permitted inside the voting compartment.'),
                    _InfoBullet(text: 'Follow the Model Code of Conduct and respect polling staff.'),
                    _InfoBullet(text: 'Senior citizens and persons with disabilities receive priority assistance.'),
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

class _InfoBullet extends StatelessWidget {
  final String text;
  const _InfoBullet({required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_outline, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
