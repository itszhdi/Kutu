import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import '../bloc/in_app_notification_bloc.dart';
import '../../domain/entities/app_notification.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LayerAppBar(title: S.of(context).notificationsTitle),
      body: BlocBuilder<InAppNotificationBloc, NotificationState>(
        builder: (context, state) {
          final now = DateTime.now();
          final visibleNotifications = state.notifications
              .where((n) => n.timestamp.isBefore(now))
              .toList();

          if (visibleNotifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 60,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    S.of(context).noNewNotifications,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ],
              ),
            );
          }
          final items = _buildListItems(context, visibleNotifications);

          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 100),
            physics: const BouncingScrollPhysics(),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              if (item is _HeaderItem) {
                return _GroupHeader(label: item.label);
              }

              final notifItem = item as _NotifItem;
              final notif = notifItem.notification;
              final isLast = notifItem.isLastInGroup;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Dismissible(
                    key: Key(notif.id),
                    direction: DismissDirection.endToStart,
                    onDismissed: (_) {
                      context.read<InAppNotificationBloc>().add(
                        RemoveNotification(notif.id),
                      );
                    },
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      color: Theme.of(context).colorScheme.error,
                      child: Icon(
                        Icons.delete,
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),
                    child: ListTile(
                      onTap: () => context.go(notif.route ?? '/my-care'),
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.tertiary.withOpacity(0.1),
                        child: Icon(
                          Icons.info_outline,
                          color: Theme.of(context).colorScheme.tertiary,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        _resolveTitle(context, notif),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        _resolveMessage(context, notif),
                        style: const TextStyle(fontSize: 13),
                      ),
                      trailing: Text(
                        "${notif.timestamp.hour}:${notif.timestamp.minute.toString().padLeft(2, '0')}",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.outline,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  if (!isLast)
                    Divider(
                      height: 1,
                      indent: 72,
                      color: Theme.of(
                        context,
                      ).colorScheme.outline.withOpacity(0.2),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  List<_ListItem> _buildListItems(
    BuildContext context,
    List<AppNotification> notifications,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final sevenDaysAgo = today.subtract(const Duration(days: 7));

    final groups = <_GroupKey, List<AppNotification>>{
      _GroupKey.today: [],
      _GroupKey.yesterday: [],
      _GroupKey.lastWeek: [],
      _GroupKey.earlier: [],
    };

    for (final n in notifications) {
      final d = DateTime(n.timestamp.year, n.timestamp.month, n.timestamp.day);
      if (!d.isBefore(today)) {
        groups[_GroupKey.today]!.add(n);
      } else if (d == yesterday) {
        groups[_GroupKey.yesterday]!.add(n);
      } else if (!d.isBefore(sevenDaysAgo)) {
        groups[_GroupKey.lastWeek]!.add(n);
      } else {
        groups[_GroupKey.earlier]!.add(n);
      }
    }

    final labels = {
      _GroupKey.today: S.of(context).notifGroupToday,
      _GroupKey.yesterday: S.of(context).notifGroupYesterday,
      _GroupKey.lastWeek: S.of(context).notifGroupLastWeek,
      _GroupKey.earlier: S.of(context).notifGroupEarlier,
    };

    final items = <_ListItem>[];
    for (final key in _GroupKey.values) {
      final group = groups[key]!;
      if (group.isEmpty) continue;
      items.add(_HeaderItem(labels[key]!));
      for (var i = 0; i < group.length; i++) {
        items.add(_NotifItem(group[i], isLastInGroup: i == group.length - 1));
      }
    }
    return items;
  }
}

String _resolveTitle(BuildContext context, AppNotification notif) {
  final s = S.of(context);
  switch (notif.i18nKey ?? _inferKeyFromTitle(notif.title)) {
    case 'morning':
      return s.notificationMorningTitle;
    case 'evening':
      return s.notificationEveningTitle;
    case 'weekly':
      return s.notifWeeklyScanTitle;
    case 'quarterly':
      return s.notifQuarterlyTitle;
    default:
      return notif.title;
  }
}

String _resolveMessage(BuildContext context, AppNotification notif) {
  final s = S.of(context);
  switch (notif.i18nKey ?? _inferKeyFromTitle(notif.title)) {
    case 'morning':
      return s.notificationMorningBody;
    case 'evening':
      return s.notificationEveningBody;
    case 'weekly':
      return s.notifWeeklyScanBody;
    case 'quarterly':
      return s.notifQuarterlyBody;
    default:
      return notif.message;
  }
}

String? _inferKeyFromTitle(String title) {
  if (title.contains('утро')) return 'morning';
  if (title.contains('вечер')) return 'evening';
  if (title.contains('Еженедельное')) return 'weekly';
  if (title.contains('Обновите')) return 'quarterly';
  return null;
}

// ─────────────────────────────────────────────────────────────────────────────
// UI Helpers & Classes
// ─────────────────────────────────────────────────────────────────────────────

enum _GroupKey { today, yesterday, lastWeek, earlier }

sealed class _ListItem {}

class _HeaderItem extends _ListItem {
  final String label;
  _HeaderItem(this.label);
}

class _NotifItem extends _ListItem {
  final AppNotification notification;
  final bool isLastInGroup;
  _NotifItem(this.notification, {required this.isLastInGroup});
}

class _GroupHeader extends StatelessWidget {
  final String label;
  const _GroupHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
