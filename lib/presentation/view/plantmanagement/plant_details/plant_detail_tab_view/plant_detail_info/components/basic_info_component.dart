import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:flutter/material.dart';

import '../../../../../../../core/styles/app_styles.dart';
import '../../../../../../../core/styles/theme/app_color.dart';

class BasicInfoComponent extends StatelessWidget {
  final double longitude;
  final double latitude;
  final String region;
  final String timeZone;
  final String ownerEmail;
  final String customerPhone;
  final String installerPhone;
  final String installerEmail;
  final String installerDate;
  final String mapAssetPath;
  final String plantAddress;
  final List<String>? installationImages;

  const BasicInfoComponent({
    super.key,
    required this.longitude,
    required this.latitude,
    required this.region,
    required this.timeZone,
    required this.ownerEmail,
    required this.customerPhone,
    required this.installerPhone,
    required this.installerEmail,
    required this.installerDate,
    required this.mapAssetPath,
    required this.plantAddress,
    this.installationImages,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: AppColors.white,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic Information Header
             Text(
             StringKeys.basicInfo,
              style: AppStyles.subHeading(color: AppColors.themeTextDark2),
            ),
            const SizedBox(height: 24),

            // Plant Address Section
            _buildLocationDetail(StringKeys.plantAddress, plantAddress),
            const SizedBox(height: 16),

            // Location Details Row
            Row(
              children: [
                Expanded(
                  child:
                      _buildLocationDetail(StringKeys.longitude, longitude.toString()),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildLocationDetail(StringKeys.latitude, latitude.toString()),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildLocationDetail(StringKeys.region, region),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Location Section
             Text(
              '${StringKeys.location}:',
              style: AppStyles.body()
            ),
            const SizedBox(height: 12),

            // Map Container
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  mapAssetPath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[100],
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.map_outlined,
                              size: 48,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Map Image',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

              _buildContactInfo(StringKeys.timeZone, timeZone),
           
            const SizedBox(height: 24),

            // Link Account Section
             Text(
              StringKeys.linkAccount,
              style: AppStyles.subHeading(color: AppColors.themeTextDark2)
            ),
            const SizedBox(height: 20),

            // Contact Information
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildContactInfo(StringKeys.ownerEmail, ownerEmail),
                      const SizedBox(height: 16),
                      _buildContactInfo(
                          StringKeys.installerNumber, installerPhone),
                      const SizedBox(height: 16),
                      _buildContactInfo(StringKeys.installerDate, installerDate),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    children: [
                      _buildContactInfo(StringKeys.customerPhone, customerPhone),
                      const SizedBox(height: 16),
                      _buildContactInfo(
                         StringKeys.installerEmail, installerEmail),
                    ],
                  ),
                ),
              ],
            ),

            // Installation Images Section (if provided)
            if (installationImages != null &&
                installationImages!.isNotEmpty) ...[
              const SizedBox(height: 32),
               Text(
                StringKeys.installationImagesNote,
                style: AppStyles.subHeading(color: AppColors.themeTextDark2)
              ),
           

              const SizedBox(height: 16),

              // Installation Images Row
              SizedBox(
            
                height: 200,
                child: ListView.builder(
                  shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: installationImages?.length,
                itemBuilder: (context,index){
                return  Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomCircularImage(
                      radius: 10,
                       isBorder: false,height: 200,width: 200,path:  installationImages?[index],),
                );
                
                }),
              )
        
              
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLocationDetail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: AppStyles.body(color: AppColors.themeTextDark2)
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppStyles.body()
        ),
      ],
    );
  }

  Widget _buildContactInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: AppStyles.body(color: AppColors.themeTextDark2)
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppStyles.body()
        ),
      ],
    );
  }
}
