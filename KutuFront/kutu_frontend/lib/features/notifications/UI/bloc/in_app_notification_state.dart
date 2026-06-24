part of 'in_app_notification_bloc.dart';

class NotificationState {
  final List<AppNotification> notifications;
  final bool hasUnread;

  NotificationState(this.notifications)
    : hasUnread = notifications.any((e) => !e.isRead);
}
