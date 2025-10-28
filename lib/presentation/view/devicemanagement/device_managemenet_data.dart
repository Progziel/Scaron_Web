import 'package:elios_app/core/widgets/overlays/custom_sucess_dialog.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_action_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management_state.dart';
import 'package:go_router/go_router.dart' show GoRouterState;
// Main content widget class
class DeviceDcontentPage extends StatelessWidget {
  const DeviceDcontentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceType =
        GoRouterState.of(context).uri.queryParameters['deviceType'];
    final deviceSN = GoRouterState.of(context).uri.queryParameters['deviceSN'];

    if (deviceType == null || deviceSN == null) {
      return Scaffold(
        body: Center(
          child: Text('Missing required parameters: deviceType or deviceSN'),
        ),
      );
    }

    return BlocProvider(
      create: (context) =>
          DeviceManagementCubit()..loadConfiguration(deviceType),
      child: DeviceDcontentView(
        deviceType: deviceType,
        deviceSN: deviceSN,
      ),
    );
  }
}

class DeviceDcontentView extends StatefulWidget {
  final String deviceType;
  final String deviceSN;

  const DeviceDcontentView({
    super.key,
    required this.deviceType,
    required this.deviceSN,
  });

  @override
  _DeviceDcontentViewState createState() => _DeviceDcontentViewState();
}

class _DeviceDcontentViewState extends State<DeviceDcontentView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(
              widget.deviceType.toLowerCase() == 'battery'
                  ? Icons.battery_full
                  : Icons.electrical_services,
              color: Colors.orange,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              '${widget.deviceType} SN:${widget.deviceSN}',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.orange,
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
      body: BlocConsumer<DeviceManagementCubit, DeviceManagementState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            showDialog(
                context: context,
                builder: (context) {
                  return CustomSucessDialog(
                    deviceName: "Soliv",
                    deviceType: "Inverter",
                    location: "New York",
                    status: "Active",
                    serialNumber: "12931903871237129037219",
                  );
                });
            context.read<DeviceManagementCubit>().clearMessages();
          } else if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
            context.read<DeviceManagementCubit>().clearMessages();
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(50.0),
                child: CircularProgressIndicator(color: Colors.orange),
              ),
            );
          }

          if (state.configuration != null) {
            return SizedBox(
              height: MediaQuery.of(context).size.height - 120,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //code for hassamR
                  // SizedBox(
                  //   width: 200,
                  //   child: DeviceTabsSidebar(
                  //       deviceType: state.deviceType ?? widget.deviceType),
                  // ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          //code for hassam
                          // Expanded(
                          //   child: DeviceConfigurationForm(
                          //       deviceType:
                          //           state.deviceType ?? widget.deviceType),
                          // ),
                          const SizedBox(height: 20),
                          const DeviceActionButtons(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text('Unable to load configuration'));
        },
      ),
    );
  }
}
