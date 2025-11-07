import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/media_widgets/upload_profile_widget.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import 'package:elios_app/presentation/logic/edit_user_management/edit_user_cubit.dart';
import 'package:elios_app/presentation/logic/edit_user_management/edit_user_state.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_state.dart';
import '../../../../core/widgets/elios_button.dart';
import '../../../../core/widgets/text_field_widget.dart';
import '../../../../core/styles/theme/app_color.dart';

class EditAccountTabWeb extends StatefulWidget {
  const EditAccountTabWeb({super.key});

  @override
  State<EditAccountTabWeb> createState() => _EditAccountTabWebState();
}

class _EditAccountTabWebState extends State<EditAccountTabWeb> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdateUserCubit, UpdateUserState>(
      builder: (context, state) {
        final cubit = context.read<UpdateUserCubit>();

        if (state.isLoading && state.user == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              UploadProfileWidget(
                path: state.user?.profileImage ?? '',
                onTap: () =>
                    context.read<UploadImageCubit>().showImagePicker(
                      context: context,
                      uploadType: UploadType.single,
                      onImagePicked: () {},
                    ),
              ),
              const SizedBox(height: 20),
              TextFieldWidget(
                maxLength: 30,
                labelText: StringKeys.fullName,
                hintText: StringKeys.fullNameHintText,
                controller: cubit.nameController,
              ),
              const SizedBox(height: 20),
              TextFieldWidget(
                labelText: StringKeys.email,
                hintText: StringKeys.emailHintText,
                controller: cubit.emailController,
                keyboardType: TextInputType.emailAddress,
                enabled: false,
              ),
              const SizedBox(height: 20),
              TextFieldWidget(
                labelText: StringKeys.phone,
                hintText: StringKeys.phoneNumberHintText,
                controller: cubit.phoneNumberController,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                  LengthLimitingTextInputFormatter(16),
                ],
                prefixIcon: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    '+1',
                    style: TextStyle(fontSize: 16, color: AppColors.darkGrey),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFieldWidget(
                labelText: StringKeys.role,
                controller: cubit.roleController,
                enabled: false,
              ),
              const SizedBox(height: 20),
              TextFieldWidget(
                labelText: StringKeys.assignUnderRole,
                controller: cubit.underRoleController,
                enabled: false,
              ),
              const SizedBox(height: 20),
              TextFieldWidget(
                labelText: StringKeys.assignUnderName,
                controller: cubit.underNameController,
                enabled: false,
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      StringKeys.status,
                      style: const TextStyle(color: AppColors.darkGrey),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.79),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.lightGrey),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          state.user?.isActive == true
                              ? StringKeys.activeUsers
                              : StringKeys.inactiveUsers,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.darkGrey,
                          ),
                        ),
                        Switch(
                          value: state.user?.isActive ?? true,
                          onChanged: (value) {
                            context.read<UpdateUserCubit>().setActiveStatus(value);
                          },
                          activeColor: AppColors.primary,
                          activeTrackColor: AppColors.primary.withOpacity(0.5),
                          inactiveThumbColor: Colors.grey,
                          inactiveTrackColor: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: EliosButton(
                  title: StringKeys.updateText,
                  backgroundColor: AppColors.primary,
                  isLoading: state.isUpdateLoading,
                  onTap: () => cubit.onUpdateUser(context),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
