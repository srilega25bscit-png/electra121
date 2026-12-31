import 'package:material_ui/material_ui.dart';

import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';

class _VotingStep {
  final int step;
  final IconData icon;
  final String title;
  final String description;

  const _VotingStep({
    required this.step,
    required this.icon,
    required this.title,
    required this.description,
  });
}

/// Illustrated step-by-step guide explaining the voting process
/// and general polling-day instructions.
class VotingProcessScreen extends StatelessWidget {
  const VotingProcessScreen({super.key});

  static const List<_VotingStep> _steps = [
    _VotingStep(
      step: 1,
      icon: Icons.location_on_rounded,
      title: 'Arrive at Your Polling Booth',
      description: 'Reach your designated polling station during voting hours with your Voter ID (EPIC) or an approved photo ID.',
    ),
    _VotingStep(
      step: 2,
      icon: Icons.fact_check_rounded,
      title: 'Identity & Roll Verification',
      description: 'The first polling officer checks your name on the electoral roll and verifies your photo ID.',
    ),
    _VotingStep(
      step: 3,
      icon: Icons.fingerprint_rounded,
      title: 'Indelible Ink & Voter Slip',
      description: 'The second polling officer applies indelible ink on your left index finger and issues a voter slip.',
    ),
    _VotingStep(
      step: 4,
      icon: Icons.how_to_vote_rounded,
      title: 'Cast Your Vote in Secret',
      description: 'Enter the voting compartment, press the blue button next to your chosen candidate on the EVM, and hear the beep.',
    ),
    _VotingStep(
      step: 5,
      icon: Icons.receipt_long_rounded,
      title: 'Verify VVPAT & Exit',
      description: 'Confirm your vote on the VVPAT slip visible for 7 seconds, then exit the polling station smoothly.',
    ),
  ];

  static const List<String> _pollingDayTips = [
    'Polling hours are typically 7:00 AM to 6:00 PM — arrive early to avoid queues.',
    'Mobile phones, cameras, and smartwatches are not allowed inside the voting compartment.',
    'Do not wear or carry party symbols, badges, or campaign material near the booth.',
    'Senior citizens, pregnant women, and persons with disabilities receive priority access.',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Voting Process')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Step-by-Step Voting Guide', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              ..._steps.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: AppCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(item.icon, color: primary, size: 28),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Step ${item.step} • ${item.title}',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(item.description, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Text('General Polling-Day Instructions', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: _pollingDayTips
                      .map(
                        (tip) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.info_outline_rounded, size: 18, color: primary),
                              const SizedBox(width: 10),
                              Expanded(child: Text(tip, style: theme.textTheme.bodyMedium)),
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
