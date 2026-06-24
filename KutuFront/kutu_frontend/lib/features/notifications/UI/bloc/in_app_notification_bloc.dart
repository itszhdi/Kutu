import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/notifications/data/repositories/in_app_notification_repository.dart';
import 'package:kutu_frontend/features/notifications/domain/entities/app_notification.dart';
part 'in_app_notification_state.dart';
part 'in_app_notification_event.dart';

class InAppNotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final InAppNotificationRepository repository;

  InAppNotificationBloc(this.repository)
    : super(NotificationState(repository.getNotifications())) {
    on<LoadNotifications>((event, emit) {
      emit(NotificationState(repository.getNotifications()));
    });

    on<MarkAllAsRead>((event, emit) async {
      await repository.markAllAsRead();
      add(LoadNotifications());
    });

    on<AddNotification>((event, emit) async {
      await repository.addNotification(event.notification);
      add(LoadNotifications());
    });

    on<RemoveNotification>((event, emit) async {
      await repository.removeNotification(event.id);
      add(LoadNotifications());
    });
  }
}
