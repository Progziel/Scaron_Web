import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/navigation/app_navigation.dart' show AppNavigation;
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';

class AddDeviceDialog extends StatefulWidget {
  const AddDeviceDialog({super.key});

  @override
  State<AddDeviceDialog> createState() => _AddDeviceDialogState();
}

class _AddDeviceDialogState extends State<AddDeviceDialog> {
  String? selectedType;
  TextEditingController snController = TextEditingController();
  final List<String> deviceTypes = [StringKeys.inverterText, StringKeys.batteryText];

  @override
  void dispose() {
    snController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        width: 500,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  StringKeys.adddeviceText,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const Text(
              StringKeys.registerNewDeviceText,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            const Text(
               StringKeys.deviceTypeText,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 50,
              child: EliosDropdown<String>(
                items: deviceTypes,
                onItemSelected: (value) {
                  setState(() {
                    selectedType = value;
                  });
                },
                getLabel: (item) => item,
                hintText:StringKeys.selectText,
              ),
            ),
            const SizedBox(height: 16),
            SettingsTextField(
              label: StringKeys.sntext,
              value: StringKeys.snhintext,
              onChanged: (val) {},
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (selectedType != null && selectedType != 'Select Type') {
                    Navigator.pop(context);
                    AppNavigation.pushNamed(
                      RouteName.assigndeviceplant,
                      queryParameters: {
                        'deviceType': selectedType!,
                        'deviceSN': snController.text,
                      },
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please select type and enter SN')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  StringKeys.saveText,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              StringKeys.devicesupportText,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

void showAddDeviceDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => const AddDeviceDialog(),
  );
}
