import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/app_images.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../logic/home/side_panel/side_panel_cubit.dart';
import '../../../../logic/home/side_panel/side_panel_state.dart';
import '../../../../logic/settings/user_profile/user_cubit.dart';
import '../../../../logic/settings/user_profile/user_state.dart';
import 'components/side_panel_item.dart';
import 'components/side_panel_item_widget.dart';

class SidePanel extends StatelessWidget {
  const SidePanel({super.key});

  @override
  Widget build(BuildContext context) {
    final isDrawer = Scaffold.of(context).hasDrawer;
    return BlocBuilder<UserProfileCubit, UserProfileState>(
        builder: (context, userState) {
      return BlocBuilder<SidePanelCubit, SidePanelState>(
        builder: (context, state) {
          final cubit = context.read<SidePanelCubit>();

          return Container(
            width: isDrawer ? null : 350,
            height: double.maxFinite,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border(
                right: BorderSide(
                  color: Colors.grey.withValues(alpha: 0.5),
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.grey.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      Center(
                        child: EliosPngAsset(
                          image: AppImages.logo,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: _getTotalItemCount(),
                          itemBuilder: (context, index) {
                            final itemData = _getItemAtIndex(index);

                            if (itemData.isChild) {
                              return AnimatedContainer(
                                duration: Duration(milliseconds: 200),
                                child: SidePanelItemWidget(
                                  item: itemData.item,
                                  isSelected: state.isChildSelected(
                                      itemData.parentIndex!,
                                      itemData.childIndex!),
                                  isExpanded: false,
                                  onTap: () {
                                    cubit.setSelectedChildIndex(
                                      itemData.parentIndex!,
                                      itemData.childIndex!,
                                      itemData.item.routeName!,
                                      arguments: itemData.item.arguments,
                                    );
                                  },
                                ),
                              );
                            } else {
                              return Column(
                                children: [
                                  SidePanelItemWidget(
                                    item: itemData.item,
                                    isSelected: state.isParentSelected(
                                        itemData.parentIndex!),
                                    isExpanded:
                                        state.isExpanded(itemData.parentIndex!),
                                    onTap: () {
                                      if (itemData.item.routeName != null) {
                                        cubit.setSelectedParentIndex(
                                          itemData.parentIndex!,
                                          itemData.item.routeName!,
                                        );
                                      } else if (itemData
                                          .item.children.isNotEmpty) {
                                        cubit.toggleExpansion(
                                            itemData.parentIndex!);
                                      }
                                    },
                                    onExpansionTap:
                                        itemData.item.children.isNotEmpty
                                            ? () => cubit.toggleExpansion(
                                                itemData.parentIndex!)
                                            : null,
                                  ),
                                  if (itemData.item.children.isNotEmpty &&
                                      state.isExpanded(itemData.parentIndex!))
                                    AnimatedContainer(
                                      duration: Duration(milliseconds: 200),
                                      child: Column(
                                        children: itemData.item.children
                                            .asMap()
                                            .entries
                                            .map((entry) {
                                          final childIndex = entry.key;
                                          final child = entry.value;
                                          return SidePanelItemWidget(
                                            item: child,
                                            isExpanded: false,
                                            isSelected: state.isChildSelected(
                                                itemData.parentIndex!,
                                                childIndex),
                                            onTap: () {
                                              cubit.setSelectedChildIndex(
                                                itemData.parentIndex!,
                                                childIndex,
                                                child.routeName!,
                                                arguments: child.arguments,
                                              );
                                            },
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                ],
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                // Padding(
                //   padding: const EdgeInsets.only(right: 50),
                //   child: EliosPngAsset(
                //     image: AppImages.authDots,
                //     scale: 0.95,
                //     color: AppColors.lightPrimary,
                //   ),
                // ),
              ],
            ),
          );
        },
      );
    });
  }

  int _getTotalItemCount() {
    return SidePanelItemList.sidePanelItems.length;
  }

  _ItemData _getItemAtIndex(int index) {
    final item = SidePanelItemList.sidePanelItems[index];
    return _ItemData(
      item: item,
      isChild: false,
      parentIndex: index,
      childIndex: -1,
    );
  }
}

class _ItemData {
  final SidePanelItem item;
  final bool isChild;
  final int? parentIndex;
  final int? childIndex;

  _ItemData({
    required this.item,
    required this.isChild,
    this.parentIndex,
    this.childIndex,
  });
}
