import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/notifications/UI/view/notifications_view.dart';
import '../bloc/in_app_notification_bloc.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    context.read<InAppNotificationBloc>().add(MarkAllAsRead());
  }

  @override
  Widget build(BuildContext context) {
    return const NotificationsView();
  }
}
