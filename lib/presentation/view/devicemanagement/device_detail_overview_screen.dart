import 'package:elios_app/presentation/view/devicemanagement/device_detail_overview.dart';
import 'package:flutter/material.dart';

class DeviceDetailOverviewScreen extends StatelessWidget {
  final String goodsId;
  final String email;
  
  const DeviceDetailOverviewScreen({
    super.key,
    required this.goodsId,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   title: const Text(
      //     'Device Details',
      //     style: TextStyle(
      //       fontSize: 20,
      //       fontWeight: FontWeight.bold,
      //     ),
      //   ),
      
      //   elevation: 1,
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back),
      //     onPressed: () => Navigator.pop(context),
      //   ),
      //   actions: [
      //     Padding(
      //       padding: const EdgeInsets.only(right: 16),
      //       child: Center(
      //         child: Container(
      //           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      //           decoration: BoxDecoration(
      //             color: Colors.green.withOpacity(0.1),
      //             borderRadius: BorderRadius.circular(20),
      //             border: Border.all(color: Colors.green.withOpacity(0.3)),
      //           ),
      //           child: Row(
      //             children: [
                  
             
                  
      //             ],
      //           ),
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
      body: DeviceDetailOverview(
        goodsId: goodsId,
        email: email,
      ),
    );
  }
}

