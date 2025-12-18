import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:go_router/go_router.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';

class AssignDevicePlantPage extends StatefulWidget {
  const AssignDevicePlantPage({super.key});

  @override
  _AssignDevicePlantPageState createState() => _AssignDevicePlantPageState();
}

class _AssignDevicePlantPageState extends State<AssignDevicePlantPage> {
  String? selectedDeviceType;
  String? selectedPlant;

  final List<String> deviceTypes = [
   StringKeys.inverterText,
   StringKeys.batteryText,
  ];

  final List<String> plantOptions = [
    'james.anderson',
    'emily.parker',
    'r.lewis',
    'olivia.m',
    'ethan.brooks',
  ];

  @override
  Widget build(BuildContext context) {
    final state = GoRouterState.of(context);
    final deviceSN = state.uri.queryParameters['deviceSN'] ?? '157966398';
    final devicetype = state.uri.queryParameters['deviceType'] ?? 'Battery';

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.battery_charging_full,
                color: AppColors.primary, size: 20),
            const SizedBox(width: 8),
            Text(
              '$devicetype SN:$deviceSN',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black54),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: EliosResponsiveness(
        mobile: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.all(20.0),
            child: _buildContent(context, deviceSN, devicetype),
          ),
        ),
        desktop: Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 50),
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 5,
              ),
            ],
          ),
          child: _buildContent(context, deviceSN, devicetype),
        ),
      ),
    );
  }

  Widget _buildContent(
      BuildContext context, String deviceSN, String devicetype) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header
        Row(
          children: [
            Icon(Icons.person, color: AppColors.primary, size: 20),
            const SizedBox(width: 8),
            Text(
             StringKeys.selectPlantText,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Plant Label
        const Text(
        StringKeys.planttext
        ),
        const SizedBox(height: 8),

        // Plant Dropdown and Add Plant Button Row
        Row(
          children: [
            Expanded(
              child: EliosDropdown<String>(
                items: plantOptions,
                onItemSelected: (value) {
                  setState(() {
                    selectedPlant = value;
                  });
                },
                getLabel: (item) => item,
                hintText: StringKeys.selectPlantText
              ),
            ),
            const SizedBox(width: 12),
            // ✅ SHOW BUTTON ONLY IF allowPlantCreation IS TRUE AND ROLE IS NOT END USER
            if ((localStorage.getUser()?.allowPlantCreation ?? false) && 
                localStorage.getUser()?.role != UserRole.endUser)
              CustomButton(
                title: StringKeys.addPlanttext,
                backgroundColor: AppColors.primary,
                borderRadius: 10,
                onTap: () {
                  AppNavigation.pushReplacementNamed(RouteName.addplant);
                },
              ),
          ],
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomButton(
              onTap: () => Navigator.of(context).pop(),
              width: 160,
              height: 50,
              title: StringKeys.backText,
              textColor: AppColors.black,
              borderColor: AppColors.grey,
              backgroundColor: AppColors.white,
              borderRadius: 10,
            ),
            const SizedBox(width: 16),
            CustomButton(
              width: 160,
              height: 50,
              title: StringKeys.nextText,
              backgroundColor: AppColors.primary,
              borderRadius: 10,
              onTap: selectedPlant != null
                  ? () {
                      AppNavigation.pushNamed(
                        RouteName.devicecontentdata,
                        queryParameters: {
                          'deviceType': devicetype,
                          'deviceSN': deviceSN 
                        },
                      );
                    }
                  : null,
            ),
          ],
        ),
      ],
    );
  }
}
