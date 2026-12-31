import 'package:material_ui/material_ui.dart';

import '../widgets/app_card.dart';
import '../widgets/responsive_layout.dart';
import 'election_info_screen.dart';
import 'registration_guide_screen.dart';
import 'required_documents_screen.dart';
import 'voter_eligibility_screen.dart';
import 'voter_id_screen.dart';

class _SearchItem {
  final String title;
  final String category;
  final String summary;
  final IconData icon;
  final Widget Function()? destinationBuilder;

  const _SearchItem({
    required this.title,
    required this.category,
    required this.summary,
    required this.icon,
    this.destinationBuilder,
  });
}

/// Global search across voter registration, eligibility, voter ID,
/// required documents, FAQs, and election information.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'Registration',
    'Eligibility',
    'Voter ID',
    'Documents',
    'FAQs',
    'Elections',
  ];

  static final List<_SearchItem> _index = [
    _SearchItem(
      title: 'Step-by-Step Voter Registration (Form 6)',
      category: 'Registration',
      summary: 'How to register online, prepare documents, and track your application.',
      icon: Icons.app_registration_rounded,
      destinationBuilder: () => const RegistrationGuideScreen(),
    ),
    _SearchItem(
      title: 'Voter Eligibility Checklist',
      category: 'Eligibility',
      summary: 'Confirm 18+ age requirement, citizenship, residency, and ID.',
      icon: Icons.verified_user_outlined,
      destinationBuilder: () => const VoterEligibilityScreen(),
    ),
    _SearchItem(
      title: 'Voter ID (EPIC) & Corrections (Form 8)',
      category: 'Voter ID',
      summary: 'Apply for EPIC, update details, transfer constituency, or check status.',
      icon: Icons.badge_outlined,
      destinationBuilder: () => const VoterIdScreen(),
    ),
    _SearchItem(
      title: 'Required Documents & Checklist',
      category: 'Documents',
      summary: 'Identity proof, age proof, and address proof examples with downloadable checklist.',
      icon: Icons.folder_copy_outlined,
      destinationBuilder: () => const RequiredDocumentsScreen(),
    ),
    _SearchItem(
      title: 'Election Types & Guidelines',
      category: 'Elections',
      summary: 'General, State, and Local elections, democratic system, and voter duties.',
      icon: Icons.event_available_outlined,
      destinationBuilder: () => const ElectionInfoScreen(),
    ),
    const _SearchItem(
      title: 'FAQ: Can I vote without my physical EPIC card?',
      category: 'FAQs',
      summary: 'Yes, if your name is on the electoral roll, you can carry e-EPIC or an approved photo ID.',
      icon: Icons.help_outline_rounded,
    ),
    const _SearchItem(
      title: 'FAQ: How long does Form 6 verification take?',
      category: 'FAQs',
      summary: 'Typically 15 to 30 days depending on Booth Level Officer verification.',
      icon: Icons.help_outline_rounded,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final q = _query.trim().toLowerCase();

    final results = _index.where((item) {
      final matchesCategory = _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          item.title.toLowerCase().contains(q) ||
          item.summary.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Electra')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  labelText: 'Search registration, eligibility, Voter ID, FAQs...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.map((cat) {
                  return ChoiceChip(
                    label: Text(cat),
                    selected: _selectedCategory == cat,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              Text('${results.length} Results', style: theme.textTheme.titleMedium),
              const SizedBox(height: 10),

              if (results.isEmpty)
                const AppCard(
                  child: Text('No matching topics found. Try another keyword.'),
                )
              else
                ...results.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AppCard(
                      onTap: item.destinationBuilder == null
                          ? null
                          : () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => item.destinationBuilder!(),
                                ),
                              );
                            },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(item.icon, color: primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.title, style: theme.textTheme.titleMedium),
                                const SizedBox(height: 2),
                                Text(item.summary, style: theme.textTheme.bodyMedium),
                                const SizedBox(height: 4),
                                Text(
                                  item.category,
                                  style: theme.textTheme.bodySmall?.copyWith(color: primary),
                                ),
                              ],
                            ),
                          ),
                          if (item.destinationBuilder != null)
                            const Icon(Icons.chevron_right_rounded),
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
