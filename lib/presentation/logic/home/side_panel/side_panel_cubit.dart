import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/presentation/logic/home/side_panel/side_panel_state.dart';
import '../../../../navigation/app_navigation.dart';

class SidePanelCubit extends Cubit<SidePanelState> {
  SidePanelCubit() : super(SidePanelState.initial()) {
    // appSocket = SocketService();
    // final user = localStorage.getUser();
    // emit(state.copyWith(appUser: user));
    setAppBarTitle(title: "Welcome Jack");
    setRouteIndex();
  }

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
}
