import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/info_header_section.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/map_preview.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/setting_dropdown.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';

class BasicInfoForm extends StatelessWidget {
  final VoidCallback nextTab;
  final bool rowLayout;
  const BasicInfoForm(
      {super.key, required this.nextTab, this.rowLayout = false});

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
              const SectionHeader(title: StringKeys.plantNameText),
              const SizedBox(height: 24),
              _rowOrColumn(rowLayout, [
                SettingsTextField(
                  label: StringKeys.plantNameText,
                  value: '',
                  onChanged: (v) {},
                ),
                SettingsDropdown<String>(
                  label: StringKeys.plantType,
                  items: const ["residential", "commercial", "industrial"],
                  onChanged: (v) {},
                  getLabel: (i) => i,
                  hintText: StringKeys.selectType,
                ),
              ]),
              const SizedBox(height: 16),
              _rowOrColumn(rowLayout, [
                SettingsTextField(
                  label: StringKeys.capacity,
                  value: '',
                  onChanged: (v) {},
                ),
                SettingsTextField(
                  label: StringKeys.region,
                  value: '',
                  onChanged: (v) {},
                ),
              ]),
              const SizedBox(height: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringKeys.location,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  MapPreview(),
                ],
              ),
              const SizedBox(height: 16),
              _rowOrColumn(rowLayout, [
                SettingsTextField(
                  label: StringKeys.latitude,
                  value: '',
                  onChanged: (v) {},
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
                SettingsTextField(
                  label: StringKeys.longitude,
                  value: '',
                  onChanged: (v) {},
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
              ]),
              const SizedBox(height: 16),
              _rowOrColumn(rowLayout, [
                SettingsDropdown<String>(
                  label: StringKeys.tariffType,
                  items: const ["flat", "tiered", "time_of_use"],
                  onChanged: (v) {},
                  getLabel: (i) => i,
                  hintText: StringKeys.selectType,
                ),
                SettingsTextField(
                  label: StringKeys.tariff,
                  value: '',
                  onChanged: (v) {},
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                ),
              ]),
              const SizedBox(height: 16),
              _rowOrColumn(rowLayout, [
                SettingsDropdown<String>(
                  label: StringKeys.timeZone,
                  items: const ["UTC+5", "UTC+6", "UTC+7"],
                  onChanged: (v) {},
                  getLabel: (i) => i,
                  hintText: StringKeys.selectTimeZone,
                ),
                SettingsTextField(
                  label: StringKeys.installationDate,
                  value: '',
                  onChanged: (v) {},
                  keyboardType: TextInputType.datetime,
                ),
              ]),
              const SizedBox(height: 16),
              SettingsTextField(
                label: StringKeys.address,
                value: '',
                onChanged: (v) {},
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              _rowOrColumn(rowLayout, [
                SettingsDropdown<String>(
                  label: StringKeys.currency,
                  items: const ["USD", "EUR", "PKR"],
                  onChanged: (v) {},
                  getLabel: (i) => i,
                  hintText: StringKeys.selectCurrency,
                ),
              ]),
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
                  ),
                  const SizedBox(width: 16),
                  CustomButton(
                    width: 160,
                    height: 50,
                    title: StringKeys.next,
                    backgroundColor: AppColors.primary,
                    borderRadius: 10,
                    onTap: nextTab,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Utility to switch between Row / Column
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
}
