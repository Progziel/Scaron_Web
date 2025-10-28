import 'package:flutter/material.dart';

import '../../../../../../../../../core/styles/theme/app_color.dart';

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
            const Text(
              'Basic Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),

            // Plant Address Section
            const Text(
              'Plant Address:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            // Location Details Row
            Row(
              children: [
                Expanded(
                  child:
                      _buildLocationDetail('Longitude', longitude.toString()),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildLocationDetail('Latitude', latitude.toString()),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildLocationDetail('Region', region),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Location Section
            const Text(
              'Location:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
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

            // Time Zone
            Text(
              'Time zone: $timeZone',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),

            // Link Account Section
            const Text(
              'Link Account',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // Contact Information
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _buildContactInfo('Owner', ownerEmail),
                      const SizedBox(height: 16),
                      _buildContactInfo(
                          'Installer phone number', installerPhone),
                      const SizedBox(height: 16),
                      _buildContactInfo('Installer date', installerDate),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    children: [
                      _buildContactInfo('Customer phone number', customerPhone),
                      const SizedBox(height: 16),
                      _buildContactInfo(
                          'Installer email address', installerEmail),
                    ],
                  ),
                ),
              ],
            ),

            // Installation Images Section (if provided)
            if (installationImages != null &&
                installationImages!.isNotEmpty) ...[
              const SizedBox(height: 32),
              const Text(
                'Installation Images & note',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),

              // Lorem ipsum text
              Text(
                'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),

              // Installation Images Row
              Row(
                children: [
                  for (int i = 0;
                      i < installationImages!.length.clamp(0, 3);
                      i++)
                    // Expanded(
                    //   child: Padding(
                    //     padding: EdgeInsets.only(
                    //       right: i < installationImages!.length - 1 ? 8 : 0,
                    //     ),
                    //     child: Container(
                    //       height: 80,
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(8),
                    //         border: Border.all(color: Colors.grey[300]!),
                    //       ),
                    //       child: ClipRRect(
                    //         borderRadius: BorderRadius.circular(8),
                    //         child: Image.asset(
                    //           installationImages![i],
                    //           fit: BoxFit.cover,
                    //           errorBuilder: (context, error, stackTrace) {
                    //             return Container(
                    //               color: Colors.grey[100],
                    //               child: Icon(
                    //                 Icons.image_outlined,
                    //                 color: Colors.grey[400],
                    //               ),
                    //             );
                    //           },
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    Container(
                      width: 60,
                      height: 60,
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: const DecorationImage(
                          image: NetworkImage(
                              'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=150&h=150&fit=crop'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // View Images Button
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {
                    // Handle view images action
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                  ),
                  child: const Text(
                    'View Images',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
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
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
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
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
