import 'package:equatable/equatable.dart';

class AppNotification extends Equatable {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;
  final String? route;
  final String? i18nKey;

  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
    this.route,
    this.i18nKey,
  });

  AppNotification copyWith({bool? isRead}) => AppNotification(
    id: id,
    title: title,
    message: message,
    timestamp: timestamp,
    isRead: isRead ?? this.isRead,
    route: route,
    i18nKey: i18nKey,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'message': message,
    'timestamp': timestamp.toIso8601String(),
    'isRead': isRead,
    if (route != null) 'route': route,
    if (i18nKey != null) 'i18nKey': i18nKey,
  };

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      AppNotification(
        id: json['id'],
        title: json['title'],
        message: json['message'],
        timestamp: DateTime.parse(json['timestamp']),
        isRead: json['isRead'] ?? false,
        route: json['route'] as String?,
        i18nKey: json['i18nKey'] as String?,
      );

  @override
  List<Object?> get props => [id, title, message, timestamp, isRead, route, i18nKey];
}
