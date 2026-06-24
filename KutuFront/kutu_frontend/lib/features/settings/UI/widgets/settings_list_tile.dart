import 'package:flutter/material.dart';

class SettingsItem {
  final String title;
  final IconData leadingIcon;
  final VoidCallback onTap;

  SettingsItem({
    required this.title,
    required this.leadingIcon,
    required this.onTap,
  });
}

class SettingsGroup extends StatelessWidget {
  final String title;
  final List<SettingsItem> items;

  const SettingsGroup({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 16),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (context, index) => Divider(
              height: 3,
              indent: 60,
              endIndent: 16,
              color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return ListTile(
                leading: Icon(
                  item.leadingIcon,
                  color: Theme.of(context).colorScheme.onSurface,
                  size: 22,
                ),
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 15,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: Theme.of(context).colorScheme.error,
                  size: 22,
                ),
                onTap: item.onTap,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 0,
                ),
                dense: true,
                shape: RoundedRectangleBorder(
                  borderRadius: _getBorderRadius(index, items.length),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  BorderRadius _getBorderRadius(int index, int total) {
    if (total == 1) return BorderRadius.circular(8);
    if (index == 0) {
      return const BorderRadius.vertical(top: Radius.circular(8), bottom: Radius.zero);
    }
    if (index == total - 1) {
      return const BorderRadius.vertical(bottom: Radius.circular(8), top: Radius.zero);
    }
    return BorderRadius.zero;
  }
}
