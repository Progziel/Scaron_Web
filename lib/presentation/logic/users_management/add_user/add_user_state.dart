import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';

class AddUserState {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;
  final String? selectedUserRole;
  final String? selectedAssignUnderRole;
  final String? selectedAssignUnderName;
  final String? selectedAssignUnderNameId;
  final List<String> availableAssignUnderRoles;
  final List<PlantListModel> availableAssignUnderNames;
  final bool isLoading;
  final bool showErrors;
  final String? errorMessage;
  final bool fromAddPlant;

  const AddUserState({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.confirmPassword = '',
    this.selectedUserRole,
    this.selectedAssignUnderRole,
    this.selectedAssignUnderName,
    this.selectedAssignUnderNameId,
    this.availableAssignUnderRoles = const [],
    this.availableAssignUnderNames = const [],
    this.isLoading = false,
    this.showErrors = false,
    this.errorMessage,
    this.fromAddPlant = false,
  });

  factory AddUserState.initial() {
    return const AddUserState();
  }

  AddUserState copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? password,
    String? confirmPassword,
    String? selectedUserRole,
    String? selectedAssignUnderRole,
    String? selectedAssignUnderName,
    String? selectedAssignUnderNameId,
    List<String>? availableAssignUnderRoles,
    List<PlantListModel>? availableAssignUnderNames,
    bool? isLoading,
    bool? showErrors,
    String? errorMessage,
    bool? fromAddPlant,
  }) {
    return AddUserState(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      selectedUserRole: selectedUserRole ?? this.selectedUserRole,
      selectedAssignUnderRole: selectedAssignUnderRole ?? this.selectedAssignUnderRole,
      selectedAssignUnderName: selectedAssignUnderName ?? this.selectedAssignUnderName,
      selectedAssignUnderNameId: selectedAssignUnderNameId ?? this.selectedAssignUnderNameId,
      availableAssignUnderRoles: availableAssignUnderRoles ?? this.availableAssignUnderRoles,
      availableAssignUnderNames: availableAssignUnderNames ?? this.availableAssignUnderNames,
      isLoading: isLoading ?? this.isLoading,
      showErrors: showErrors ?? this.showErrors,
      errorMessage: errorMessage ?? this.errorMessage,
      fromAddPlant: fromAddPlant ?? this.fromAddPlant,
    );
  }
}