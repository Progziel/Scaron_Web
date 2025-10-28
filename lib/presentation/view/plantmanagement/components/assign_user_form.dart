import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_suggestions_field.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';

class AssignUserForm extends StatelessWidget {
  final List<Map<String, String>> users;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const AssignUserForm({
    super.key,
    required this.users,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              // Header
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

              // Plant Owner field
              _buildField(
                StringKeys.plantOwner,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: EliosSuggestionsField<String>(
                            hintText: 'Input email and select user', // No StringKey match; left as is
                            onChanged: (query) async {
                              return users
                                  .map((user) => user['email'] ?? '')
                                  .where((email) => email
                                      .toLowerCase()
                                      .contains(query.toLowerCase()))
                                  .toList();
                            },
                            onItemSelected: (user) {
                              debugPrint("Selected user: $user");
                            },
                            getLabel: (user) =>
                                user.substring(0, 1).toUpperCase(),
                            getTitle: (user) =>
                                users.firstWhere(
                                    (u) => u['email'] == user)['name'] ??
                                '',
                            getSubTitle: (user) => user,
                            emptyText: 'No users found', // No StringKey match; left as is
                            searchingText: 'Searching users...', // No StringKey match; left as is
                            showSelectedOnField: true,
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => AppNavigation.pushReplacementNamed(
                            RouteName.adduserpage,
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.primary),
                              color: AppColors.primarylightcolor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Image.asset(AppImages.adduserimages),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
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
    );
  }

  Widget _buildField(String label, Widget field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        field,
      ],
    );
  }
}