import 'package:material_ui/material_ui.dart';

import '../services/localization/localization_service.dart';

/// Easy one-tap English / Tamil language switcher button.
class LanguageSwitcher extends StatelessWidget {
  final LocalizationService localization;

  const LanguageSwitcher({super.key, required this.localization});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<AppLanguage>(
      tooltip: localization.tr('language'),
      icon: const Icon(Icons.translate_rounded),
      initialValue: localization.language,
      onSelected: (lang) => localization.setLanguage(lang),
      itemBuilder: (context) => [
        PopupMenuItem(
          value: AppLanguage.en,
          child: Row(
            children: [
              if (!localization.isTamil) const Icon(Icons.check, size: 18),
              if (!localization.isTamil) const SizedBox(width: 8),
              Text(localization.tr('english')),
            ],
          ),
        ),
        PopupMenuItem(
          value: AppLanguage.ta,
          child: Row(
            children: [
              if (localization.isTamil) const Icon(Icons.check, size: 18),
              if (localization.isTamil) const SizedBox(width: 8),
              Text(localization.tr('tamil')),
            ],
          ),
        ),
      ],
    );
  }
}
