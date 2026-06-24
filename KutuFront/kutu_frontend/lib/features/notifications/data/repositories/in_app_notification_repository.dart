import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/app_notification.dart';

class InAppNotificationRepository {
  final SharedPreferences prefs;
  static const String _key = 'in_app_notifications';

  InAppNotificationRepository(this.prefs);

  List<AppNotification> getNotifications({bool includeFuture = false}) {
    final strList = prefs.getStringList(_key) ?? [];
    final now = DateTime.now();

    var parsed = strList
        .map((e) => AppNotification.fromJson(jsonDecode(e)))
        .toList();

    if (!includeFuture) {
      parsed = parsed.where((e) => e.timestamp.isBefore(now)).toList();
    }

    parsed.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return parsed;
  }

  Future<void> addNotification(AppNotification notification) async {
    final list = getNotifications(includeFuture: true);

    final index = list.indexWhere((e) => e.id == notification.id);
    if (index >= 0) {
      list[index] = notification;
    } else {
      list.add(notification);
    }

    await prefs.setStringList(
      _key,
      list.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  Future<void> removeNotification(String id) async {
    final list = getNotifications(includeFuture: true);
    list.removeWhere((element) => element.id == id);
    await prefs.setStringList(
      _key,
      list.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  Future<void> clearAll() async {
    await prefs.remove(_key);
  }

  Future<void> markAllAsRead() async {
    final list = getNotifications(includeFuture: true);
    final updated = list.map((e) => e.copyWith(isRead: true)).toList();
    await prefs.setStringList(
      _key,
      updated.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  bool get hasUnread => getNotifications().any((e) => !e.isRead);
}
