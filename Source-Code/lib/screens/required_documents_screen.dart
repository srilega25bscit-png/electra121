import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/responsive_layout.dart';

class _DocumentCategory {
  final String title;
  final IconData icon;
  final List<String> examples;

  const _DocumentCategory({
    required this.title,
    required this.icon,
    required this.examples,
  });
}

/// Organizes Identity Proof, Age Proof, and Address Proof with examples
/// and a downloadable/copyable checklist.
class RequiredDocumentsScreen extends StatefulWidget {
  const RequiredDocumentsScreen({super.key});

  @override
  State<RequiredDocumentsScreen> createState() => _RequiredDocumentsScreenState();
}

class _RequiredDocumentsScreenState extends State<RequiredDocumentsScreen> {
  static const List<_DocumentCategory> _categories = [
    _DocumentCategory(
      title: 'Identity Proof',
      icon: Icons.badge_outlined,
      examples: [
        'Aadhaar Card',
        'Indian Passport',
        'PAN Card',
        'Driving License',
        'Government / PSU Employee ID',
      ],
    ),
    _DocumentCategory(
      title: 'Age Proof',
      icon: Icons.cake_outlined,
      examples: [
        'Birth Certificate',
        'Class 10 / 12 Marksheet or Certificate',
        'Indian Passport',
        'PAN Card',
        'Aadhaar Card',
      ],
    ),
    _DocumentCategory(
      title: 'Address Proof',
      icon: Icons.home_outlined,
      examples: [
        'Aadhaar Card',
        'Water / Electricity / Gas Bill (latest)',
        'Bank or Post Office Passbook',
        'Indian Passport',
        'Registered Rent / Lease Agreement',
      ],
    ),
  ];

  final Set<String> _selected = <String>{};

  Future<void> _downloadChecklist() async {
    final buffer = StringBuffer('ELECTRA - VOTER REGISTRATION DOCUMENT CHECKLIST\n\n');
    for (final category in _categories) {
      buffer.writeln('${category.title}:');
      for (final doc in category.examples) {
        final mark = _selected.contains('${category.title}:$doc') ? '[x]' : '[ ]';
        buffer.writeln('  $mark $doc');
      }
      buffer.writeln();
    }

    await Clipboard.setData(ClipboardData(text: buffer.toString()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Document checklist copied & ready to save/share!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Required Documents')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select the documents you have ready for voter registration or updates:',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              ..._categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(category.icon, color: primary),
                            const SizedBox(width: 10),
                            Text(category.title, style: theme.textTheme.titleLarge),
                          ],
                        ),
                        const Divider(height: 20),
                        ...category.examples.map((doc) {
                          final key = '${category.title}:$doc';
                          final isChecked = _selected.contains(key);
                          return CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            value: isChecked,
                            title: Text(doc, style: theme.textTheme.bodyLarge),
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  _selected.add(key);
                                } else {
                                  _selected.remove(key);
                                }
                              });
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                );
              }),
              PrimaryButton(
                label: 'Download Checklist (${_selected.length} selected)',
                icon: Icons.download_rounded,
                onPressed: _downloadChecklist,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
