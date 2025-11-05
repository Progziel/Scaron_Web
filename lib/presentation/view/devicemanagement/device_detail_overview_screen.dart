import 'package:elios_app/presentation/view/devicemanagement/device_detail_overview.dart';
import 'package:elios_app/core/widgets/elios_button.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    return BlocProvider(
      create: (context) => DeviceDetailCubit(goodsId: goodsId, email: email)
        ..getDeviceDetailByGoodsId(goodsId),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: const Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: Text(
                  'Device Details',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              elevation: 1,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
        
            ),
            body: DeviceDetailOverview(
              goodsId: goodsId,
              email: email,
            ),
          );
        },
      ),
    );
  }
}

