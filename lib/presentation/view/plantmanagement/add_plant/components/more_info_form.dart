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
import 'package:elios_app/presentation/logic/plant_management/add_plant/add_plant_cubit.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/styles/app_styles.dart';
import '../../../../../data/app_data/plant_data_list.dart';
import '../../../../logic/upload_images/upload_images_state.dart';


class MoreInfoForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback previousTab;
  final VoidCallback onCreate;
  final bool rowLayout;


  const MoreInfoForm({
    super.key,
    required this.formKey,
    required this.previousTab,
    required this.onCreate,
    this.rowLayout = false, 
  });

  @override
  Widget build(BuildContext context) {

   

    return Builder(
      builder: (context) {
        final cubit = context.read<AddPlantCubit>();
        final state = context.read<AddPlantCubit>().state;
        return  Form(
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
                          StringKeys.moreInfo,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
        
                    _rowOrColumn(rowLayout, [
                      EliosDropdown<String>(
                        items: state.installerList.map((i) => i.id!).toList(),
                        selectedItem: state.plantModel.installerId,
                        onItemSelected: (id) {
                          final installer = state.installerList.firstWhere((i) => i.id == id);
                          cubit.updateInstaller(id, installer.fullName ?? '');
                        },
                        getLabel: (id) {
                          final i = state.installerList.firstWhere(
                            (i) => i.id == id,
                            orElse: () => state.installerList.first,
                          );
                          return i.fullName ?? '';
                        },
                        hintText: StringKeys.selectInstaller,
                        labelText: StringKeys.installerName,
                        validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                      ),
                      EliosDropdown<String>(
                        labelText: StringKeys.gridConnectionType,
                        selectedItem: state.plantModel.gridConnectionType,
                        items: plantConnectionTypeList,
                        onItemSelected: cubit.updateGridConnectionType,
                        getLabel: (l) => l,
                        hintText: StringKeys.selectType,
                        validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                      ),
                    ]),
                    const SizedBox(height: 16),
        
                    SizedBox(
                      width: 780,
          
                      child: EliosDateField(
                        
                        onChanged: cubit.updateGridConnectionDate,
                        labelText: StringKeys.gridConnectionDate,
                        hintText: StringKeys.selectDate,
                        firstDate: DateTime.now(),
                        // validator: (d) => d == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(StringKeys.plantImage,style: AppStyles.body(),),
                    SpaceH10(),
                    UploadSingleImageWidget(
                      
                      onTap: () => context.read<UploadImageCubit>().showImagePicker(
                        context: context,
                        uploadType: UploadType.single,
                        onImagePicked: () {},
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: MediaPickerGrid(
                        onImagePicked: () {},
                        onRemovePressed:  context.read<UploadImageCubit>().removeMedia,
                      ),
                    ),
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
                         Text(StringKeys.notifyPlantOwner,style: AppStyles.body(),),
                        const Spacer(),
                        SwitchWidget(
                          value: state.plantModel.notifyCustomer ?? false,
                          onChanged: cubit.updateNotifyPlantOwner,
                        ),
                      ],
                    ),
                     Text(
                      StringKeys.sendInstallationNotification,
                    style: AppStyles.body2(),
                    ),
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
                          title: StringKeys.create,
                          isLoading: state.isLoading,
                          backgroundColor: AppColors.primary,
                          isPrimaryLoader: false,
                          borderRadius: 10,
                          onTap: onCreate,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
        );
      }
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
      children: filtered
          .expand((w) => [w, const SizedBox(height: 16)])
          .toList()
        ..removeLast(),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}