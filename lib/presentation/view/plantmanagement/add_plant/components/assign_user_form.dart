import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/logic/plant_management/add_plant/add_plant_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/elios_assets.dart';
import '../../../../../navigation/app_navigation.dart' show AppNavigation;
import '../../../../../navigation/route_name.dart';

class AssignUserForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback onNext;
  final VoidCallback onBack;


  const AssignUserForm({
    super.key,
    required this.formKey,
    required this.onNext,
    required this.onBack, 
  });

  @override
  Widget build(BuildContext context) {


    return Builder(
      builder: (context) {
        final cubit = context.read<AddPlantCubit>();
        final state = context.read<AddPlantCubit>().state;

        return Form(
          key: formKey,
          child: Container(
            color: Colors.grey[50],
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(width: 4, height: 24, color: Colors.orange),
                        const SizedBox(width: 8),
                        const Text(
                          StringKeys.assignUser,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
        
                    _buildField(
                      StringKeys.plantOwner,
                      Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          EliosDropdown<String>(
                            width: 400,
                            
                            items: state.userList.map((u) => u.id!).toList(),
                            selectedItem: state.plantModel.customerId,
                            onItemSelected: (id) {
                              final user = state.userList.firstWhere((u) => u.id == id);
                              cubit.updateSelectedUser(id, user.email ?? '');
                            },
                            getLabel: (id) {
                              final user = state.userList.firstWhere(
                                (u) => u.id == id,
                                orElse: () => state.userList.first,
                              );
                              return user.fullName ?? '';
                            },
                            labelText: StringKeys.plantOwner,
                            validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                          ),
                           SpaceW10(),
                          GestureDetector(
                            onTap: () async {
                                // Navigate to add user page and wait for return
                                await AppNavigation.pushNamedWithResult(
                                  RouteName.adduserpage,
                                  extra: {'fromAddPlant': true},
                                );
                                // Refresh user list when returning from add user page
                                if (context.mounted) {
                                  final cubit = context.read<AddPlantCubit>();
                                  cubit.fetchUserList(showLoading: false);
                                }
                            } ,
                            child: Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border: Border.all(color: AppColors.lightGrey),
                                shape: BoxShape.circle,
                              ),
                              child: const EliosAsset(image: AppImages.adduserimages),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
        
                    Row(
                      children: [
                        CustomButton(
                          width: 160,
                          height: 50,
                          title: StringKeys.back,
                          textColor: AppColors.black,
                          borderColor: AppColors.grey,
                          backgroundColor: AppColors.white,
                          borderRadius: 10,
                          onTap: onBack,
                        ),
                        const SizedBox(width: 16),
                        CustomButton(
                          width: 160,
                          height: 50,
                          title: StringKeys.next,
                          backgroundColor: AppColors.primary,
                          borderRadius: 10,
                          onTap: onNext,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildField(String label, Widget field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        const SizedBox(height: 8),
        field,
      ],
    );
  }
}