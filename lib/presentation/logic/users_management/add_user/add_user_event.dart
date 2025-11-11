

import '../../../../core/utils/app_logger_util.dart';

class UserCreatedEvent {
  final String userId;
  final String userName;
  final String email;

  UserCreatedEvent({
    required this.userId,
    required this.userName,
    required this.email,
  });
}

// Simple EventBus implementation
class EventBus {
  static final EventBus _instance = EventBus._internal();

  factory EventBus() {
    return _instance;
  }

  EventBus._internal();

  final Map<Type, List<Function>> _listeners = {};

  void on<T>(Function(T) listener) {
    if (!_listeners.containsKey(T)) {
      _listeners[T] = [];
    }
    _listeners[T]!.add(listener as Function);
  }

  void off<T>(Function(T) listener) {
    if (_listeners.containsKey(T)) {
      _listeners[T]!.removeWhere((l) => l == listener);
    }
  }

  void fire<T>(T event) {
    if (_listeners.containsKey(T)) {
      for (var listener in _listeners[T]!) {
        try {
          (listener as Function(T))(event);
        } catch (e) {
          AppLogger.info('Error in listener: $e');
        }
      }
    }
  }

  void clear() {
    _listeners.clear();
  }
}