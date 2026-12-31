import 'package:material_ui/material_ui.dart';

import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/responsive_layout.dart';

class _EligibilityItem {
  final String title;
  final String description;
  final IconData icon;

  const _EligibilityItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}

/// Interactive voter eligibility checker explaining age, citizenship,
/// residency, and documentation requirements.
class VoterEligibilityScreen extends StatefulWidget {
  const VoterEligibilityScreen({super.key});

  @override
  State<VoterEligibilityScreen> createState() => _VoterEligibilityScreenState();
}

class _VoterEligibilityScreenState extends State<VoterEligibilityScreen> {
  static const List<_EligibilityItem> _items = [
    _EligibilityItem(
      icon: Icons.cake_outlined,
      title: 'Age Requirement (18+ Years)',
      description: 'You must be at least 18 years old on or before the official qualifying date.',
    ),
    _EligibilityItem(
      icon: Icons.public_outlined,
      title: 'Citizenship',
      description: 'You must be a citizen of the country to be eligible for voter registration.',
    ),
    _EligibilityItem(
      icon: Icons.home_outlined,
      title: 'Ordinary Residency',
      description: 'You must ordinarily reside in the constituency where you apply to vote.',
    ),
    _EligibilityItem(
      icon: Icons.badge_outlined,
      title: 'Valid ID & Address Proof',
      description: 'You have a valid government-issued photo ID and proof of current address.',
    ),
  ];

  late List<bool> _checked;

  @override
  void initState() {
    super.initState();
    _checked = List<bool>.filled(_items.length, false);
  }

  int get _completedCount => _checked.where((v) => v).length;
  bool get _allMet => _completedCount == _items.length;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Voter Eligibility')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Status Summary Card
              AppCard(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (_allMet ? Colors.green : primary).withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _allMet ? Icons.check_circle_rounded : Icons.fact_check_outlined,
                        color: _allMet ? Colors.green : primary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _allMet ? 'Eligible to Register!' : 'Eligibility Checklist',
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _allMet
                                ? 'You meet all basic voter eligibility requirements.'
                                : '$_completedCount of ${_items.length} requirements confirmed',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text('Confirm Your Requirements', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),

              ...List.generate(_items.length, (index) {
                final item = _items[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    padding: EdgeInsets.zero,
                    child: CheckboxListTile(
                      value: _checked[index],
                      onChanged: (val) => setState(() => _checked[index] = val ?? false),
                      secondary: Icon(item.icon, color: primary),
                      title: Text(item.title, style: theme.textTheme.titleMedium),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(item.description, style: theme.textTheme.bodyMedium),
                      ),
                      controlAffinity: ListTileControlAffinity.trailing,
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              PrimaryButton(
                label: 'Reset Checklist',
                icon: Icons.refresh_rounded,
                onPressed: () => setState(() => _checked = List<bool>.filled(_items.length, false)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
