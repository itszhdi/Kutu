part of 'in_app_notification_bloc.dart';

abstract class NotificationEvent {}

class LoadNotifications extends NotificationEvent {}

class MarkAllAsRead extends NotificationEvent {}

class AddNotification extends NotificationEvent {
  final AppNotification notification;
  AddNotification(this.notification);
}

class RemoveNotification extends NotificationEvent {
  final String id;
  RemoveNotification(this.id);
}
