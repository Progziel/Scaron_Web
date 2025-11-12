import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/repositories/auth_repository/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/presentation/logic/home/side_panel/side_panel_state.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/utils.dart';
import '../../../../initializer.dart';
import '../../../../navigation/app_navigation.dart';
import '../../../../navigation/route_name.dart';

class SidePanelCubit extends Cubit<SidePanelState> {
  SidePanelCubit() : super(SidePanelState.initial()) {
    // appSocket = SocketService();
    // final user = localStorage.getUser();
    // emit(state.copyWith(appUser: user));
    setAppBarTitle(title: "Welcome");
    setRouteIndex();
  }
final authRepository  = sl<AuthRepository>();
  void setSelectedIndex(
    int index,
    BuildContext context,
    String routeName,
  ) {
    emit(state.copyWith(selectedIndex: index));
    AppNavigation.pushReplacementNamed(routeName);
  }

  void setSelectedParentIndex(int index, String routeName) {
    emit(state.copyWith(
      selectedIndex: index,
      clearSelectedChild: true,
    ));
    AppNavigation.pushReplacementNamed(routeName);
  }

  void setSelectedChildIndex(int parentIndex, int childIndex, String routeName,
      {Map<String, dynamic>? arguments, bool toggle = false}) {
    emit(state.copyWith(
      selectedIndex: parentIndex,
      selectedChildIndex: childIndex,
    ));
    AppNavigation.pushReplacementNamed(routeName, extra: arguments);
    if (toggle) {
      toggleExpansion(parentIndex, clearSelectedChild: !toggle);
    }
  }

  void toggleExpansion(int index, {bool clearSelectedChild = true}) {
    final expandedItems = Set<int>.from(state.expandedItems);
    if (expandedItems.contains(index) && clearSelectedChild) {
      expandedItems.remove(index);
    } else {
      expandedItems.add(index);
    }
    emit(state.copyWith(expandedItems: expandedItems));
  }

  void setUser(UserModel user) {
    emit(state.copyWith(appUser: user));
  }

  void setRouteIndex() {
    final index = AppNavigation.getSidePanelIndexFromRoute();
  
    emit(state.copyWith(selectedIndex: index));
  }

  void setAppBarTitle({required String title}) {
    emit(state.copyWith(appBarTitle: title));
  }

  void buildState() {
    emit(state);
  }

  @override
  Future<void> close() {
    // appSocket.disconnect();
    return super.close();
  }

// Future<void> logout(BuildContext context) async {
//     emit(state.copyWith(status: LogoutStatus.loading));

//     final response = await networkRepository.post(
//       url: AppUrls.logOutCurrent,
//       data: {
//         "refreshToken": localStorage.getRefreshToken(),
//       },
//     );

//     if (!response.failed) {
//       // Success
//       await localStorage.clear();
//       sidePanelCubit.setSelectedIndex(0, context, RouteName.login);
//       emit(state.copyWith(status: LogoutStatus.success));
//     } else {
//       // Failure
//       emit(state.copyWith(
//         status: LogoutStatus.failure,
//         errorMessage: response.message,
//       ));
//     }
//   }
 void onLogOut(BuildContext context,) {
    authRepository
        .logOut()
        .then(
          (response) => response.fold(
            (error) {
              showCustomSnackbar(
                context: context,
                message: error,
                type: SnackbarType.error,
              );
            },
            (success) {
              showCustomSnackbar(
                context: context,
                message: StringKeys.userLogOutSuccess,
                type: SnackbarType.success,
              );
            localStorage.clear();
           setSelectedIndex(0, context, RouteName.login);
              // emit(state.copyWith());
             
            },
          ),
        );
  }



}
