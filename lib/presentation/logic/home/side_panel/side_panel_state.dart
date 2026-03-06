import 'package:elios_app/data/models/user_model/user_model.dart';

class SidePanelState {
  
  final int selectedIndex;
  final int? selectedChildIndex;
  final Set<int> expandedItems;
  String appBarTitle;
  UserModel appUser;

  SidePanelState({
    required this.selectedIndex,
    this.selectedChildIndex,
    this.appBarTitle = '',
    required this.expandedItems,
    required this.appUser,
  });

  factory SidePanelState.initial() => SidePanelState(
        selectedIndex: 0,
        selectedChildIndex: null,
        expandedItems: {},
        appUser: UserModel(),
      );

  SidePanelState copyWith({
    int? selectedIndex,
    int? selectedChildIndex,
    Set<int>? expandedItems,
    bool? clearSelectedChild,
    String? appBarTitle,
    UserModel? appUser,
  }) =>
      SidePanelState(
        appBarTitle: appBarTitle ?? this.appBarTitle,
        selectedIndex: selectedIndex ?? this.selectedIndex,
        selectedChildIndex: clearSelectedChild == true
            ? null
            : (selectedChildIndex ?? this.selectedChildIndex),
        expandedItems: expandedItems ?? this.expandedItems,
        appUser: appUser ?? this.appUser,
      );

  bool isParentSelected(int parentIndex) {
    return selectedIndex == parentIndex && selectedChildIndex == null;
  }

  bool isChildSelected(int parentIndex, int childIndex) {
    return selectedIndex == parentIndex && selectedChildIndex == childIndex;
  }

  bool isExpanded(int index) {
    return expandedItems.contains(index);
  }
}
