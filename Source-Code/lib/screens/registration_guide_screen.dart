import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';

class _StepItem {
  final int stepNumber;
  final String title;
  final String description;

  const _StepItem({
    required this.stepNumber,
    required this.title,
    required this.description,
  });
}

class _OfficialLink {
  final String title;
  final String subtitle;
  final String url;

  const _OfficialLink({
    required this.title,
    required this.subtitle,
    required this.url,
  });
}

/// Step-by-step voter registration guide with required details and official links.
class RegistrationGuideScreen extends StatelessWidget {
  const RegistrationGuideScreen({super.key});

  static const List<_StepItem> _steps = [
    _StepItem(
      stepNumber: 1,
      title: 'Verify Eligibility',
      description: 'Confirm you are 18+ years old, a citizen, and an ordinary resident of your constituency.',
    ),
    _StepItem(
      stepNumber: 2,
      title: 'Prepare Required Documents',
      description: 'Keep digital copies of your photo, age proof, and current address proof ready.',
    ),
    _StepItem(
      stepNumber: 3,
      title: 'Submit Form 6',
      description: 'Fill out Form 6 online on the official Voter Services Portal or at your local Booth Level Officer.',
    ),
    _StepItem(
      stepNumber: 4,
      title: 'Track & Download e-EPIC',
      description: 'Use your reference ID to track verification and download your digital Voter ID card.',
    ),
  ];

  static const List<String> _requiredDetails = [
    'Recent passport-size color photograph',
    'Proof of Age (Birth Certificate, Passport, PAN, or School Certificate)',
    'Proof of Address (Aadhaar, Utility Bill, Passport, or Bank Passbook)',
    'Active mobile number and email address for OTP & status alerts',
  ];

  static const List<_OfficialLink> _officialLinks = [
    _OfficialLink(
      title: 'National Voter Services Portal',
      subtitle: 'Apply for Form 6, track status & download e-EPIC',
      url: 'https://voters.eci.gov.in',
    ),
    _OfficialLink(
      title: 'Election Commission of India',
      subtitle: 'Official guidelines, schedules & press releases',
      url: 'https://eci.gov.in',
    ),
  ];

  Future<void> _copyLink(BuildContext context, _OfficialLink link) async {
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
      appBar: AppBar(title: const Text('Registration Guide')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Step-by-Step Instructions', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              ..._steps.map(
                (step) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: primary,
                          child: Text(
                            '${step.stepNumber}',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(step.title, style: theme.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(step.description, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Text('Required Details & Documents', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: _requiredDetails
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle_outline, size: 20, color: primary),
                              const SizedBox(width: 10),
                              Expanded(child: Text(item, style: theme.textTheme.bodyLarge)),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 20),

              Text('Official Portals', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              ..._officialLinks.map(
                (link) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    onTap: () => _copyLink(context, link),
                    child: Row(
                      children: [
                        Icon(Icons.open_in_new_rounded, color: primary),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(link.title, style: theme.textTheme.titleMedium),
                              Text(link.subtitle, style: theme.textTheme.bodyMedium),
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
