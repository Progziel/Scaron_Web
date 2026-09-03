import 'package:elios_app/presentation/logic/settings/user_profile/user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/translation/string_keys.dart';
import '../../../../../core/utils/common_util.dart';
import '../../../../../core/utils/validation_util.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/confirmation_dialog.dart';
import '../../../../../core/widgets/media_widgets/upload_profile_widget.dart';
import '../../../../../core/widgets/text_field_widget.dart';
import '../../../../logic/settings/user_profile/user_state.dart';
import '../../../../logic/upload_images/upload_images_cubit.dart';
import '../../../../logic/upload_images/upload_images_state.dart';

class ProfileSettings extends StatelessWidget {
  const ProfileSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UploadImageCubit>(
        create: (context) => UploadImageCubit(),
        child: BlocProvider<UserProfileCubit>(
          create: (context) => UserProfileCubit(
            uploadImageCubit: context.read<UploadImageCubit>(),
          ),
          child: BlocBuilder<UserProfileCubit, UserProfileState>(
            builder: (context, state) {
              final cubit = context.read<UserProfileCubit>();
              final formKey = GlobalKey<FormState>();
              return Scaffold(
                  backgroundColor: Colors.grey[50],
                  body: Container(
                    color: Colors.white,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                UploadProfileWidget(
                                  path: state.user?.profileImage ?? '',
                                  onTap: () => context
                                      .read<UploadImageCubit>()
                                      .showImagePicker(
                                        context: context,
                                        uploadType: UploadType.profile,
                                        onImagePicked: () {},
                                      ),
                                ),
                                const SizedBox(width: 16),
                                // Name and Email
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.user?.name ??
                                          StringKeys.fullNameHintText,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      state.user?.email ??
                                          StringKeys.emailHintext,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),

                            // Form Fields
                            Row(
                              children: [
                                Expanded(
                                  child: TextFieldWidget(
                                    labelText: StringKeys.fullName,
                                    hintText: StringKeys.enterYourName,
                                    controller: cubit.nameController,
                                    maxLength: 30,
                                    onChanged: (val) {},
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Please enter full name';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 24),
                                Expanded(
                                  child: TextFieldWidget(
                                    labelText: StringKeys.email,
                                    hintText: StringKeys.enterYourEmail,
                                    controller: cubit.emailController,
                                    readOnly: true,
                                    onChanged: (val) {},
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Please enter email';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFieldWidget(
                                    labelText: StringKeys.address,
                                    hintText: StringKeys.enterYourAddress,
                                    controller: cubit.addressController,
                                    onChanged: (val) {},
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Please enter address';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 24),
                                Expanded(
                                  child: TextFieldWidget(
                                    labelText: StringKeys.phone,
                                    hintText: StringKeys.phone,
                                    controller: cubit.phoneNumberController,
                                    keyboardType: TextInputType.phone,
                                    onChanged: (val) {},
                                    inputFormatters: CommonUtil.phoneFormatter,
                                    validator: PhoneValidator.validate,
                                  ),
                                )
                              ],
                            ),

                            const SizedBox(height: 32),
                            CustomButton(
                                width: 300,
                                title: StringKeys.update,
                                backgroundColor: AppColors.primary,
                                isLoading: state.isUpdateLoading,
                                isPrimaryLoader: false,
                                onTap: () {
                                  if (formKey.currentState!.validate()) {
                                    cubit.onUpdateUser(context);
                                  }
                                }),
                            const SizedBox(height: 16),
                            CustomButton(
                              width: 300,
                              title: StringKeys.deleteAccount,
                              backgroundColor: Colors.white,
                              borderColor: Colors.red.shade700,
                              textColor: Colors.red.shade700,
                              isLoading: state.isDeleteLoading,
                              isPrimaryLoader: false,
                              onTap: state.isDeleteLoading
                                  ? null
                                  : () {
                                      showDialog<void>(
                                        
                                        context: context,
                                        builder: (dialogContext) {
                                          return ConfirmationDialog(
                                            
                                            title:
                                                StringKeys.deleteAccountTitle,
                                            message: StringKeys
                                                .deleteAccountMessage,
                                            onYesPressed: () {
                                              cubit.deleteAccount(context);
                                            },
                                          );
                                        },
                                      );
                                    },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ));
            },
          ),
        ));
  }
}
