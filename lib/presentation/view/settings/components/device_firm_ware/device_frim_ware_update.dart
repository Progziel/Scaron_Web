import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/app_styles.dart';
import '../../../../../core/translation/string_keys.dart';
import '../../../../../core/widgets/text_field_widget.dart';
import '../../../../logic/settings/device_firm_ware/device_firm_ware_cubit.dart';
import '../../../../logic/settings/device_firm_ware/device_firm_ware_state.dart';
import '../../../../../core/widgets/elios_dropdown.dart';
import 'components/device_file_container.dart';

class DeviceFirmwareUpgrade extends StatelessWidget {
  const DeviceFirmwareUpgrade({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FirmwareUpgradeCubit>(
      create: (_) => FirmwareUpgradeCubit(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<FirmwareUpgradeCubit>();

          return BlocConsumer<FirmwareUpgradeCubit, FirmwareUpgradeState>(
            listener: (context, state) {
              // Sync text fields
              if (state.firmWareModel.title != cubit.titleController.text) {
                cubit.titleController.text = state.firmWareModel.title ?? '';
              }
              if (state.firmWareModel.version != cubit.versionController.text) {
                cubit.versionController.text =
                    state.firmWareModel.version ?? '';
              }
              if (state.firmWareModel.releaseNotes !=
                  cubit.releaseNotesController.text) {
                cubit.releaseNotesController.text =
                    state.firmWareModel.releaseNotes ?? '';
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(StringKeys.uploadTheFirmware,
                        style: AppStyles.subHeading(
                            color: AppColors.themeTextDark2)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Flexible(
                          child: TextFieldWidget(
                            labelText: StringKeys.firmWareTitle,
                            hintText: StringKeys.enterFirmWareTitle,
                            controller: cubit.titleController,
                            onChanged: cubit.updateTitle,
                            maxLength: 25,
                            validator: (v) =>
                                v?.isEmpty ?? true ? 'Required' : null,
                          ),
                        ),
                        SpaceW20(),
                        Flexible(
                          child: TextFieldWidget(
                            labelText: StringKeys.firmWareVersion,
                            hintText: StringKeys.enterFirmWareVersion,
                            controller: cubit.versionController,
                                maxLength: 25,
                            onChanged: cubit.updateVersion,
                            validator: (v) =>
                                v?.isEmpty ?? true ? 'Required' : null,
                          ),
                        ),
                      ],
                    ),
                      SpaceH20(),
                    Text(
                      StringKeys.selectdevicetext,
                      style: AppStyles.body(),
                    ),
                       SpaceH10(),
                    EliosDropdown<String>(
                      width: 800,
                      items: [StringKeys.inverter, StringKeys.battery],
                      selectedItem: state.firmWareModel.type,
                      onItemSelected: (item) =>
                          cubit.selectDeviceType(item ?? ''),
                      getLabel: (l) => l,
                    ),
           
                    SpaceH40(),
                    DeviceFileContainer(
                      onFileSelected: (bytes, name) {
                        cubit.updateFile(
                          context,
                          bytes: bytes,
                          fileName: name,
                        );
                      },
                      initialBytes: state.selectedBytes,
                      initialName: state.selectedFileName,
                    ),
                    const SizedBox(height: 12),
                    if (state.isUploading) ...[
                      const Text('Uploading file...'),
                      LinearProgressIndicator(
                        value: double.tryParse(state.uploadProgress) ?? 0 / 100,
                        backgroundColor: AppColors.grey,
                      ),
                      const SizedBox(height: 12),
                    ],
                    SizedBox(
                         width: 800,
                      child: TextFieldWidget(
                        
                        labelText: StringKeys.releaseNotes,
                        maxLines: 3,
                        hintText: StringKeys.releaseNotesHint,
                        controller: cubit.releaseNotesController,
                        onChanged: cubit.updateReleaseNotes,
                        validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                      ),
                    ),
                    SpaceH30(),
                    CustomButton(
                      width: 800,
                      title: StringKeys.uploadDeployFirmWare,
                      isLoading: state.isSubmitting,
                      backgroundColor: AppColors.primary,
                      onTap: state.isUploading || state.isSubmitting
                          ? null
                          : () => cubit.submit(context),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
