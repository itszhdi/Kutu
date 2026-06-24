import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/notifications/UI/bloc/in_app_notification_bloc.dart';
import 'package:kutu_frontend/features/notifications/domain/entities/app_notification.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:flutter_timezone/flutter_timezone.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  // Set to true to fire all notifications within seconds for testing.
  static const bool testMode = false;

  static const int morningNotificationId = 1;
  static const int eveningNotificationId = 2;
  static const int weeklyNotificationId = 3;
  static const int quarterlyNotificationId = 4;

  static const String _quarterlyKey =
      'quarterly_care_notification_last_scheduled';

  Future<void> init() async {
    if (_isInitialized) return;

    tz_data.initializeTimeZones();
    final timezoneInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timezoneInfo.toString()));

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('ic_notification');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload != null && payload.isNotEmpty) {
          Future.microtask(() => GetIt.I<GoRouter>().go(payload));
        }
      },
    );

    final androidImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImplementation?.requestNotificationsPermission();
    await androidImplementation?.requestExactAlarmsPermission();

    _isInitialized = true;
  }

  NotificationDetails _notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'routine_reminders',
        'Routine Reminders',
        channelDescription: 'Напоминания об утреннем и вечернем уходе',
        importance: Importance.max,
        priority: Priority.high,
        icon: 'ic_notification',
        playSound: true,
        enableVibration: true,
        fullScreenIntent: true,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
  }

  Future<void> scheduleRoutineReminder({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required bool isCompletedForToday,
  }) async {
    final now = tz.TZDateTime.now(tz.local);

    tz.TZDateTime scheduledDate;
    DateTimeComponents? recurrence;

    if (testMode) {
      // Fire in 5 s (morning) or 10 s (evening), no daily recurrence.
      final offsetSeconds = id == morningNotificationId ? 5 : 10;
      scheduledDate = now.add(Duration(seconds: offsetSeconds));
    } else {
      scheduledDate = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );
      if (scheduledDate.isBefore(now) || isCompletedForToday) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }
      recurrence = DateTimeComponents.time;
    }

    try {
      await _notificationsPlugin.zonedSchedule(
        id: id,
        scheduledDate: scheduledDate,
        notificationDetails: _notificationDetails(),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        title: title,
        body: body,
        matchDateTimeComponents: recurrence,
      );
    } catch (e) {
      print('❌ [УВЕДОМЛЕНИЯ] Ошибка планирования: $e');
    }

    final notificationId =
        'routine_${id}_${scheduledDate.year}_${scheduledDate.month}_${scheduledDate.day}';

    final notification = AppNotification(
      id: notificationId,
      title: title,
      message: body,
      timestamp: scheduledDate,
      i18nKey: id == morningNotificationId ? 'morning' : 'evening',
    );

    GetIt.I<InAppNotificationBloc>().add(AddNotification(notification));

    final delay = scheduledDate.difference(now);
    if (delay.inHours < 24 && !delay.isNegative) {
      Timer(delay, () {
        GetIt.I<InAppNotificationBloc>().add(LoadNotifications());
      });
    }
  }

  Future<void> scheduleWeeklyScanReminder({
    String title = 'Еженедельное сканирование',
    String body = 'Необходимо выполнить еженедельное сканирование.',
  }) async {
    final now = tz.TZDateTime.now(tz.local);

    final tz.TZDateTime scheduled;
    final DateTimeComponents? recurrence;

    if (testMode) {
      scheduled = now.add(const Duration(seconds: 15));
      recurrence = null;
    } else {
      scheduled = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        9,
        0,
      ).add(const Duration(days: 7));
      recurrence = DateTimeComponents.dayOfWeekAndTime;
    }

    try {
      await _notificationsPlugin.zonedSchedule(
        id: weeklyNotificationId,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: _notificationDetails(),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: recurrence,
        payload: '/scan',
      );
    } catch (e) {
      print('❌ [NOTIFICATIONS] Weekly schedule error: $e');
    }

    final notification = AppNotification(
      id: 'weekly_scan_${scheduled.year}_${scheduled.month}_${scheduled.day}',
      title: title,
      message: body,
      timestamp: scheduled,
      route: '/scan',
      i18nKey: 'weekly',
    );
    GetIt.I<InAppNotificationBloc>().add(AddNotification(notification));
  }

  Future<void> checkAndScheduleQuarterlyCareSuggestion({
    String title = 'Обновите уход за кожей',
    String body = 'Прошло 3 месяца — рекомендуем обновить программу ухода.',
  }) async {
    final prefs = GetIt.I<SharedPreferences>();
    final now = DateTime.now();

    if (!testMode) {
      final lastStr = prefs.getString(_quarterlyKey);
      if (lastStr != null) {
        final last = DateTime.parse(lastStr);
        if (now.difference(last).inDays < 90) return;
      }
    }

    final nowTz = tz.TZDateTime.now(tz.local);
    final scheduled = testMode
        ? nowTz.add(const Duration(seconds: 20))
        : tz.TZDateTime(
            tz.local,
            nowTz.year,
            nowTz.month,
            nowTz.day,
            9,
            0,
          ).add(const Duration(days: 90));

    try {
      await _notificationsPlugin.zonedSchedule(
        id: quarterlyNotificationId,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: _notificationDetails(),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: '/scan',
      );
    } catch (e) {
      print('❌ [NOTIFICATIONS] Quarterly schedule error: $e');
    }

    if (!testMode) {
      await prefs.setString(_quarterlyKey, now.toIso8601String());
    }

    final notification = AppNotification(
      id: 'quarterly_care_${scheduled.year}_${scheduled.month}',
      title: title,
      message: body,
      timestamp: scheduled,
      route: '/scan',
      i18nKey: 'quarterly',
    );
    GetIt.I<InAppNotificationBloc>().add(AddNotification(notification));
  }

  Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id: id);
  }

  Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
    if (testMode) {
      // Also clear the quarterly cooldown so next call schedules again.
      final prefs = GetIt.I<SharedPreferences>();
      await prefs.remove(_quarterlyKey);
    }
    print('✅ [УВЕДОМЛЕНИЯ] Все уведомления отменены');
  }

  Future<void> showTestNotification() async {
    try {
      await _notificationsPlugin.show(
        id: 888,
        title: 'Мгновенный тест 🚀',
        body: 'Если вы видите это, права работают!',
        notificationDetails: _notificationDetails(),
      );
      print('✅ [УВЕДОМЛЕНИЯ] Мгновенное уведомление отправлено');

      final testNotification = AppNotification(
        id: 'test_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Мгновенный тест 🚀',
        message: 'Если вы видите это, права работают!',
        timestamp: DateTime.now(),
      );
      GetIt.I<InAppNotificationBloc>().add(AddNotification(testNotification));
    } catch (e) {
      print('❌ [УВЕДОМЛЕНИЯ] Ошибка мгновенного уведомления: $e');
    }
  }
}
