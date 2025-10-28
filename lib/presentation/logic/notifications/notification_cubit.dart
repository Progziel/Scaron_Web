import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/notifications/notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationState.empty());
}
