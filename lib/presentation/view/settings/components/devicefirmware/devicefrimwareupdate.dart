import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import '../../../../logic/settings/settings_state.dart';
import '../../../../../core/widgets/elios_dropdown.dart';

class DeviceFirmwareUpgrade extends StatefulWidget {
  const DeviceFirmwareUpgrade({super.key});

  @override
  State<DeviceFirmwareUpgrade> createState() => _DeviceFirmwareUpgradeState();
}

class _DeviceFirmwareUpgradeState extends State<DeviceFirmwareUpgrade>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: Column(
            children: [
              Expanded(
                child: FirmwareUpgradeTab(state: state, cubit: cubit),
              ),
            ],
          ),
        );
      },
    );
  }
}

class FirmwareUpgradeTab extends StatefulWidget {
  final SettingsState state;
  final SettingsCubit cubit;

  const FirmwareUpgradeTab({
    super.key,
    required this.state,
    required this.cubit,
  });

  @override
  State<FirmwareUpgradeTab> createState() => _FirmwareUpgradeTabState();
}

class _FirmwareUpgradeTabState extends State<FirmwareUpgradeTab> {
  String? selectedDeviceType;
  String? selectedDeviceCategory;
  String? selectedInverterType;
  String? selectedFile;
  String releaseNotes = '';
  bool isUploading = false;
  bool isDeploymentStarted = false;
  List<FirmwareFile> uploadedFiles = [];

  final List<String> deviceTypes = [
    'Solar Panel',
    'Inverter',
    'Battery',
    'Monitoring Device',
  ];

  final List<String> deviceCategories = [
    'Residential',
    'Commercial',
    'Industrial',
    'Hybrid',
  ];

  final List<String> inverterTypes = [
    'String Inverter',
    'Power Optimizer',
    'Micro Inverter',
    'Central Inverter',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Upload the latest firmware file to upgrade all compatible devices across the platform. The system will automatically detect eligible devices and deploy updates over-the-air.',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xff3A3A3A),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),
            if (!isDeploymentStarted) ...[
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Device Type',
                      value: selectedDeviceType,
                      items: deviceTypes,
                      onChanged: (value) {
                        setState(() {
                          selectedDeviceType = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Device Category',
                      value: selectedDeviceCategory,
                      items: deviceCategories,
                      onChanged: (value) {
                        setState(() {
                          selectedDeviceCategory = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Inverter Type',
                      value: selectedInverterType,
                      items: inverterTypes,
                      onChanged: (value) {
                        setState(() {
                          selectedInverterType = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 24),
                  Spacer(),
                ],
              ),
              const SizedBox(height: 32),
              _buildFileUploadArea(),
              const SizedBox(height: 32),
              SizedBox(
                width: 600,
                child: SettingsTextField(
                  label: "Release Notes",
                  onChanged: (val) {},
                  hint: "Bug fixes, SOC calibration improvements, etc.",
                ),
              ),
              const SizedBox(height: 32),
              CustomButton(
                width: 285,
                borderRadius: 10,
                title: "Upload & Deploy Firmware",
                onTap: isUploading ? null : _uploadAndDeployFirmware,
                backgroundColor: AppColors.primary,
              ),
            ] else ...[
              _buildDeploymentSection(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    // Filter out 'Select type' from items for EliosDropdown
    final filteredItems = items.where((item) => item != 'Select type').toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: EliosDropdown<String>(
            items: filteredItems,
            selectedItem: value,
            width: 500,
            hintText: 'Select type',
            getLabel: (item) => item,
            onItemSelected: onChanged,
            fillColor: Colors.grey[50],
          ),
        ),
      ],
    );
  }

  Widget _buildFileUploadArea() {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey[300]!,
          style: BorderStyle.solid,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add,
              size: 30,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Drop your files here',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w600,
              color: Color(0xff363939),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: _selectFile,
                child: Text(
                  'Browse file',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const Text(
                '  from your computer',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeploymentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Firmware uploaded and deployment started.',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0xff3A3A3A),
          ),
        ),
        const SizedBox(height: 24),

        // Uploaded Files
        Row(
          children: [
            _buildFileProgress('procurement_ic.zip', 30),
            const SizedBox(width: 16),
            _buildFileProgress('procurement_hi.zip', 45),
            const SizedBox(width: 16),
            _buildAddMoreButton(),
          ],
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: 600,
          child: SettingsTextField(
            label: "Release Notes",
            onChanged: (val) {},
            readOnly: true,
            value: "Software Update V.3",
            fillColor: Color(0xffE1E1E1),
          ),
        )
      ],
    );
  }

  Widget _buildFileProgress(String fileName, int progress) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.folder_zip,
                size: 16,
                color: Colors.grey[600],
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  fileName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff363939),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.more_vert,
                size: 16,
                color: Colors.grey[600],
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 4,
          ),
          const SizedBox(height: 4),
          Text(
            '$progress%',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddMoreButton() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.add,
        color: AppColors.primary,
        size: 24,
      ),
    );
  }

  void _selectFile() {
    // Simulate file selection
    setState(() {
      selectedFile = 'firmware_update.zip';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('File selected: firmware_update.zip'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _uploadAndDeployFirmware() async {
    if (selectedDeviceType == null ||
        selectedDeviceCategory == null ||
        selectedInverterType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select all device configuration options'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isUploading = true;
    });

    // Simulate upload process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isUploading = false;
      isDeploymentStarted = true;
      uploadedFiles = [
        FirmwareFile('procurement_ic.zip', 30),
        FirmwareFile('procurement_hi.zip', 45),
      ];
    });
  }
}

class FirmwareFile {
  final String name;
  final int progress;

  FirmwareFile(this.name, this.progress);
}
