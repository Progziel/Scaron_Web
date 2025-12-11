import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_suggestions_field.dart';
import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';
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
                          FormField<PlantListModel>(
                            initialValue: state.plantModel.customerId != null && state.userList.isNotEmpty
                                ? state.userList.firstWhere(
                                    (u) => u.id == state.plantModel.customerId,
                                    orElse: () => state.userList.first,
                                  )
                                : null,
                            validator: (value) => value == null ? 'Required' : null,
                            builder: (field) {
                              // Get selected user name for pre-filling
                              final selectedUser = state.plantModel.customerId != null && state.userList.isNotEmpty
                                  ? state.userList.firstWhere(
                                      (u) => u.id == state.plantModel.customerId,
                                      orElse: () => state.userList.first,
                                    )
                                  : null;
                              
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 400,
                                    child: EliosSuggestionsField<PlantListModel>(
                                      hintText: 'Search and select user...',
                                      preFilledValue: selectedUser?.fullName,
                                      onChanged: (query) async {
                                        // Filter users based on search query
                                        final queryLower = query.toLowerCase();
                                        return state.userList
                                            .where((user) {
                                              final name = (user.fullName ?? '').toLowerCase();
                                              final email = (user.email ?? '').toLowerCase();
                                              return name.contains(queryLower) || 
                                                     email.contains(queryLower);
                                            })
                                            .toList();
                                      },
                                      onItemSelected: (user) {
                                        cubit.updateSelectedUser(user.id, user.email ?? '');
                                        field.didChange(user);
                                      },
                                      getLabel: (user) => user.fullName ?? '',
                                      getTitle: (user) => user.fullName ?? '',
                                      getSubTitle: (user) => user.email ?? '',
                                      showSelectedOnField: true,
                                      decoration: InputDecoration(
                                        hintText: 'Search and select user...',
                                        hintStyle: TextStyle(color: Colors.grey[400]),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(
                                            color: field.hasError 
                                                ? Colors.red 
                                                : Colors.grey[300]!,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(
                                            color: field.hasError 
                                                ? Colors.red 
                                                : Colors.grey[300]!,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                          borderSide: BorderSide(
                                            color: field.hasError 
                                                ? Colors.red 
                                                : Colors.orange,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: Colors.grey[50],
                                        contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (field.hasError)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4, left: 8),
                                      child: Text(
                                        field.errorText ?? '',
                                        style: const TextStyle(
                                          color: Colors.red,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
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