import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/overlays/custom_sucess_dialog.dart'
    show showPlantSuccessDialog;
import 'package:elios_app/presentation/view/plantmanagement/components/info_header_section.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/info_installation_images.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/setting_dropdown.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';

class MoreInfoForm extends StatelessWidget {
  final VoidCallback previousTab;
  final List<String> gridConnectionTypes;
  final Function(String) onGridTypeSelected;
  final String? selectedGridType;
  final bool rowLayout;

  const MoreInfoForm({
    super.key,
    required this.previousTab,
    required this.gridConnectionTypes,
    required this.onGridTypeSelected,
    required this.selectedGridType,
    this.rowLayout = false,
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
              const SectionHeader(
                  title: StringKeys.gridConnectionType),
              const SizedBox(height: 24),
              _rowOrColumn(rowLayout, [
                SettingsTextField(
                  label: StringKeys.installerName,
                  value: '',
                  onChanged: (v) {},
                ),
                SettingsDropdown<String>(
                  label: StringKeys.gridConnectionType,
                  items: gridConnectionTypes,
                  onChanged: (value) {
                    if (value != null) onGridTypeSelected(value);
                  },
                  selectedItem: selectedGridType,
                  getLabel: (i) => i,
                  hintText: StringKeys.selectType,
                ),
              ]),
              const SizedBox(height: 16),
              SettingsTextField(
                label: StringKeys.gridConnectionDate,
                value: '',
                onChanged: (v) {},
                keyboardType: TextInputType.datetime,
              ),
              const SizedBox(height: 16),
              SettingsTextField(
                label: StringKeys.notes,
                value: '',
                maxLines: 3,
                onChanged: (v) {},
              ),
              const SizedBox(height: 24),
              const InstallationImages(),
              const SizedBox(height: 24),
              Row(
                children: [
                  Text(
                    StringKeys.notifyPlantOwner,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: true,
                    onChanged: (v) {},
                    activeColor: Colors.orange,
                  ),
                ],
              ),
              Text(
                StringKeys.sendInstallationNotification,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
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
                    backgroundColor: AppColors.primary,
                    borderRadius: 10,
                    onTap: () {
                      showPlantSuccessDialog(
                        context,
                        plantName: 'xyz7334@Temp',
                        plantType: selectedGridType ?? 'Residential',
                        plantOwner: 'John alex',
                        capacity: '6 kWh',
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _rowOrColumn(bool row, List<Widget> children) {
  if (row) {
    return Row(
      children: children
          .expand((w) => [Expanded(child: w), const SizedBox(width: 16)])
          .toList()
        ..removeLast(),
    );
  }
  return Column(
    children: children.expand((w) => [w, const SizedBox(height: 16)]).toList()
      ..removeLast(),
  );
}
