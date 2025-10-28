import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';

class AddUserPage extends StatefulWidget {
  const AddUserPage({super.key});

  @override
  _AddUserPageState createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  @override
  Widget build(BuildContext context) {
    String fullName = '';
    String email = '';
    String password = '';
    String confirmPassword = '';
    String phone = '';

    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(AppImages.assignusericon),
                  const SizedBox(width: 4),
                  const Text(
                    'Add New User',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  // Simulate image upload (replace with actual image picker logic)
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Image upload feature to be implemented')),
                  );
                },
                child: Center(
                  child: Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(60),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(AppImages.galleryicon),
                          Text("Upload Image")
                        ],
                      )),
                ),
              ),
              const SizedBox(height: 16),
              SettingsTextField(
                label: 'Full Name',
                onChanged: (value) => setState(() => fullName = value),
                keyboardType: TextInputType.name,
              ),
              const SizedBox(height: 16),
              SettingsTextField(
                label: 'Email',
                onChanged: (value) => setState(() => email = value),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              SettingsTextField(
                label: 'Password',
                onChanged: (value) => setState(() => password = value),
                keyboardType: TextInputType.visiblePassword,
                obscureText: true, // Note: Requires update to SettingsTextField
              ),
              const SizedBox(height: 16),
              SettingsTextField(
                label: 'Confirm Password',
                onChanged: (value) => setState(() => confirmPassword = value),
                keyboardType: TextInputType.visiblePassword,
                obscureText: true, // Note: Requires update to SettingsTextField
              ),
              const SizedBox(height: 16),
              SettingsTextField(
                label: 'Phone Number',
                onChanged: (value) => setState(() => phone = value),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),
              CustomButton(
                width: 220,
                title: "Add User",
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return EliosAlertDialog(
                          asset: AppImages.success,
                          title: "Success",
                          buttonText: "Ok",
                          subTitle: "User Added Successfully",
                          onTap: () {
                            AppNavigation.pop();
                            AppNavigation.popUntil(RouteName.users);
                          },
                        );
                      });
                },
                backgroundColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
      desktop: Padding(
        padding: const EdgeInsets.only(bottom: 200),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(AppImages.assignusericon),
                  const SizedBox(width: 4),
                  const Text(
                    'Add New User',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
              const Divider(), // Added divider as per your code
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  // Simulate image upload (replace with actual image picker logic)
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Image upload feature to be implemented')),
                  );
                },
                child: Center(
                  child: Container(
                      height: 160,
                      width: 160,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(80),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(AppImages.galleryicon),
                          Text("Upload Image")
                        ],
                      )),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: 'Full Name',
                      onChanged: (value) => setState(() => fullName = value),
                      keyboardType: TextInputType.name,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: 'Email',
                      onChanged: (value) => setState(() => email = value),
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: 'Password',
                      onChanged: (value) => setState(() => password = value),
                      keyboardType: TextInputType.visiblePassword,
                      obscureText:
                          true, // Note: Requires update to SettingsTextField
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: 'Confirm Password',
                      onChanged: (value) =>
                          setState(() => confirmPassword = value),
                      keyboardType: TextInputType.visiblePassword,
                      obscureText:
                          true, // Note: Requires update to SettingsTextField
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: 'Phone Number',
                      onChanged: (value) => setState(() => phone = value),
                      keyboardType: TextInputType.phone,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDropdownField('Select Role', 'End User',
                        ['End User', 'Admin', 'Manager']),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField('Assign Under Role', 'Admin',
                        ['Admin', 'User', 'Moderator']),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDropdownField('Assign Under', 'Jack Daniels',
                        ['Jack Daniels', 'John Doe', 'Jane Smith']),
                  ),
                ],
              ),

              // const SizedBox(height: 24),

              const SizedBox(height: 16),

              CustomButton(
                width: 220,
                title: "Add User",
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return EliosAlertDialog(
                          asset: AppImages.success,
                          title: "Success",
                          buttonText: "Ok",
                          subTitle: "User Added Successfully",
                          onTap: () {
                            AppNavigation.pop();
                            AppNavigation.popUntil(RouteName.users);
                          },
                        );
                      });
                },
                backgroundColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField(
      String label, String? selectedValue, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        EliosDropdown<String>(
          height: 50,
          items: items,
          selectedItem: selectedValue,
          onItemSelected: (item) {
            // Handle dropdown change
          },
          getLabel: (label) => label,
        ),
      ],
    );
  }
}
