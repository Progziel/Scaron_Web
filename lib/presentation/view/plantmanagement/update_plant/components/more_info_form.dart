import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/date_field_widget.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/media_widgets/media_grid_widget.dart';
import 'package:elios_app/core/widgets/media_widgets/upload_single_image_widget.dart';
import 'package:elios_app/core/widgets/switch_widget.dart';
import 'package:elios_app/core/widgets/text_field_widget.dart';
import 'package:elios_app/presentation/logic/plant_management/update_plant/update_plant_cubit.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/app_styles.dart';
import '../../../../../data/app_data/plant_data_list.dart';
import '../../../../logic/plant_management/update_plant/update_plant_state.dart';
import '../../../../logic/upload_images/upload_images_state.dart';

class UpdateMoreInfoForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback previousTab;
  final VoidCallback onUpdate;
  final bool rowLayout;

  const UpdateMoreInfoForm({
    super.key,
    required this.formKey,
    required this.previousTab,
    required this.onUpdate,
    this.rowLayout = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdatePlantCubit, UpdatePlantState>(
      builder: (context, state) {
        final cubit = context.read<UpdatePlantCubit>();
        final uploadCubit = context.read<UploadImageCubit>();
        final plantModel = context.read<UpdatePlantCubit>().state.plantModel;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          uploadCubit.setInitialImages(
            singleImageUrl: plantModel.plantProfile,
            mediaFilesUrls: plantModel.plantImage ?? [],
          );
        });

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
                    _header(StringKeys.moreInfo),
                    const SizedBox(height: 24),
                    _rowOrColumn(rowLayout, [
                      EliosDropdown<String>(
                        labelText: StringKeys.gridConnectionType,
                        selectedItem: state.plantModel.gridConnectionType,
                        items: plantConnectionTypeList,
                        onItemSelected: cubit.updateGridConnectionType,
                        getLabel: (l) => l,
                        hintText: StringKeys.selectType,
                        validator: (v) =>
                            v?.isEmpty ?? true ? 'Required' : null,
                      ),
                      EliosDateField(
                        labelText: StringKeys.gridConnectionDate,
                        hintText: StringKeys.selectDate,
                        firstDate: DateTime(2014),
                        allowPast: true,
                        preFilledDate: state.plantModel.gridConnectionDate !=
                                    null &&
                                DateTime.tryParse(
                                        state.plantModel.gridConnectionDate!) !=
                                    null
                            ? DateTime.parse(
                                state.plantModel.gridConnectionDate!)
                            : null,
                        onChanged: cubit.updateGridConnectionDate,
                      ),
                    ]),
                    const SizedBox(height: 16),
                    const SizedBox(height: 16),
                    Text(StringKeys.plantImage, style: AppStyles.body()),
                    SpaceH10(),
                    UploadSingleImageWidget(
                      onTap: () => uploadCubit.showImagePicker(
                        context: context,
                        uploadType: UploadType.single,
                        onImagePicked: () {},
                      ),
                      isUpload: false,
                      path: uploadCubit.state.singleImageUrl,
                    ),
                    const SizedBox(height: 8),
                    BlocBuilder<UploadImageCubit, UploadImageState>(
                        builder: (context, state) {
                      final cubit = context.read<UploadImageCubit>();
                      return MediaPickerGrid(
                        mediaUrls: cubit.state.mediaFilesUrls,
                        onRemovePressed: cubit.removeMedia,
                      );
                    }),
                    SpaceH10(),
                    TextFieldWidget(
                      controller: cubit.notesController,
                      labelText: StringKeys.notes,
                      hintText: StringKeys.inputNotes,
                      maxLines: 6,
                      onChanged: cubit.updateNotes,
                      validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Text(StringKeys.notifyPlantOwner,
                            style: AppStyles.body()),
                        const Spacer(),
                        SwitchWidget(
                          value: state.plantModel.notifyCustomer ?? false,
                          onChanged: cubit.updateNotifyPlantOwner,
                        ),
                      ],
                    ),
                    Text(StringKeys.sendInstallationNotification,
                        style: AppStyles.body2()),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        CustomButton(
                          width: 160,
                          height: 50,
                          title: StringKeys.cancel,
                          textColor: AppColors.black,
                          borderColor: AppColors.grey,
                          backgroundColor: AppColors.white,
                          borderRadius: 10,
                          onTap: previousTab,
                        ),
                        const SizedBox(width: 16),
                        CustomButton(
                          width: 160,
                          height: 50,
                          title: StringKeys.update,
                          isLoading: state.isLoading,
                          backgroundColor: AppColors.primary,
                          borderRadius: 10,
                          onTap: onUpdate,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _header(String title) {
    return Row(
      children: [
        Container(width: 4, height: 24, color: Colors.orange),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.orange)),
      ],
    );
  }

  Widget _rowOrColumn(bool row, List<Widget> children) {
    final filtered = children.whereType<Widget>().toList();
    if (row) {
      return Row(
        children: filtered
            .expand((w) => [Expanded(child: w), const SizedBox(width: 16)])
            .toList()
          ..removeLast(),
      );
    }
    return Column(
      children: filtered.expand((w) => [w, const SizedBox(height: 16)]).toList()
        ..removeLast(),
    );
  }
}
