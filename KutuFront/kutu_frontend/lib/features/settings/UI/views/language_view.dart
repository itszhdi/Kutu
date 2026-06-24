import 'package:flutter/material.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class LanguageView extends StatelessWidget {
  final String currentLocaleCode;
  final ValueChanged<String> onLanguageSelected;

  const LanguageView({
    super.key,
    required this.currentLocaleCode,
    required this.onLanguageSelected,
  });

  static const List<Map<String, String>> _languages = [
    {'code': 'ru', 'name': 'Русский язык', 'flag': 'russian.png'},
    {'code': 'kk', 'name': 'Qazaq tili', 'flag': 'kazakh.png'},
    {'code': 'en', 'name': 'English', 'flag': 'america.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: LayerAppBar(title: S.of(context).languageTitle),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 22.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _languages.map((lang) {
            final isSelected = lang['code'] == currentLocaleCode;

            return _buildLanguageTile(
              context,
              name: lang['name']!,
              flagFileName: lang['flag']!,
              isSelected: isSelected,
              onTap: () => onLanguageSelected(lang['code']!),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildLanguageTile(
    BuildContext context, {
    required String name,
    required String flagFileName,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 22.0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.onSurface,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 25,
              height: 25,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                'assets/images/$flagFileName',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Theme.of(context).colorScheme.onSurface,
                  );
                },
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                name,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                color: Theme.of(context).colorScheme.onSurface,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }
}
