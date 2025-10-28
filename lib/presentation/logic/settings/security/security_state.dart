
import '../../../../data/models/user_model/session_model.dart';
import '../../../../data/models/user_model/user_model.dart';

class SecurityState {
  final bool isLoading;
  final String? errorMessage;
  final UserModel? user;
  final List<SessionModel> sessions; 

  SecurityState({
    this.isLoading = false,
    this.errorMessage,
    this.user,
    this.sessions = const [], 
  });

  factory SecurityState.initial() {
    return SecurityState();
  }

  SecurityState copyWith({
    bool? isLoading,
    String? errorMessage,
    UserModel? user,
    List<SessionModel>? sessions,
  }) {
    return SecurityState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      user: user ?? this.user,
      sessions: sessions ?? this.sessions,
    );
  }
}