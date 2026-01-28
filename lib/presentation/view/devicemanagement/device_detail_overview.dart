import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_detail_shimmer.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_energy_flow.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../logic/device_detail/device_generator/device_generator_cubit.dart';
import '../../logic/device_detail/device_graph/battery_graph_cubit.dart';
import '../../logic/device_detail/device_graph/battery-graph_state.dart';
import '../../logic/device_detail/device_graph/device_graph_cubit.dart';
import '../../logic/device_detail/device_graph/device_graph_state.dart';
import 'device_graph/battery_graph_view.dart' show DeviceBatteryGraphCard;
import 'device_graph/device_graph_view.dart';

class DeviceDetailOverview extends StatefulWidget {
  final String goodsId;
  final String email;
  final String? status;

  const DeviceDetailOverview({
    super.key,
    required this.goodsId,
    required this.email,
    this.status,
  });

  @override
  State<DeviceDetailOverview> createState() => _DeviceDetailOverviewState();
}

class _DeviceDetailOverviewState extends State<DeviceDetailOverview> {
  bool _isFlowDiagramInteracting = false;
  bool _isGraphInteracting = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Absorb scale gestures (pinch zoom) only when NOT interacting with diagram/graph
      // This prevents page-level pinch zoom while allowing diagram zoom
      onScaleStart: (_) {
        // Only block if not interacting with diagram or graph
        if (!_isFlowDiagramInteracting && !_isGraphInteracting) {
          // Absorb the gesture to prevent page zoom
        }
      },
      onScaleUpdate: (_) {
        // Prevent page zoom during scale update
        if (!_isFlowDiagramInteracting && !_isGraphInteracting) {
          // Absorb to prevent page zoom
        }
      },
      onScaleEnd: (_) {},
      behavior: HitTestBehavior
          .translucent, // Don't block all touches, just intercept scale
      child: BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
        builder: (context, state) {
          // Use sn from deviceDetail if available, otherwise fallback to goodsId
          final effectiveSn = state.deviceDetail?.sn ?? widget.goodsId;

          return MultiBlocProvider(
            providers: [
              BlocProvider(
                  create: (context) => DeviceGraphCubit(
                      goodsId: widget.goodsId, email: widget.email)),
              BlocProvider(
                  key: ValueKey('battery_graph_$effectiveSn'),
                  create: (context) => DeviceBatteryGraphCubit(
                      sn: effectiveSn.isNotEmpty
                          ? effectiveSn
                          : widget.goodsId)),
              BlocProvider(
                  create: (context) => DeviceGeneratorCubit(
                      goodsId: widget.goodsId, email: widget.email))
            ],
            child: _buildContent(state, effectiveSn),
          );
        },
      ),
    );
  }

  Widget _buildContent(DeviceDetailState state, String effectiveSn) {
    if (state.isLoading) {
      return EliosResponsiveness(
        mobile: const DeviceDetailMobileShimmer(),
        desktop: const DeviceDetailShimmer(),
      );
    }

    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        physics: (_isFlowDiagramInteracting || _isGraphInteracting)
            ? const NeverScrollableScrollPhysics()
            : const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Device Information
            DeviceInformation(
                goodsId: widget.goodsId,
                email: widget.email,
                status: widget.status),
            const SizedBox(height: 16),
            // Energy Flow Diagram
            state.deviceDetail?.deviceType == 'INVERTER'
                ? BlocBuilder<DeviceGraphCubit, DeviceGraphState>(
                    builder: (context, graphState) {
                    return DeviceEnergyFlow(
                      isMobile: true,
                      goodIds: widget.goodsId,
                      email: widget.email,
                      selectedDate: graphState.selectedDate,
                      onInteractionChanged: (isInteracting) {
                        setState(() {
                          _isFlowDiagramInteracting = isInteracting;
                        });
                      },
                    );
                  })
                : BlocBuilder<DeviceBatteryGraphCubit, DeviceBatteryGraphState>(
                    builder: (context, batteryState) {
                    return DeviceEnergyFlow(
                      isMobile: true,
                      goodIds: widget.goodsId,
                      email: widget.email,
                      selectedDate: batteryState.selectedDate,
                      onInteractionChanged: (isInteracting) {
                        setState(() {
                          _isFlowDiagramInteracting = isInteracting;
                        });
                      },
                    );
                  }),
            const SizedBox(height: 16),
            // Operating Data
            state.deviceDetail?.deviceType == 'INVERTER'
                ? DeviceGraphCard()
                : DeviceBatteryGraphCard(sn: effectiveSn),
          ],
        ),
      ),
      desktop: SingleChildScrollView(
        physics: (_isFlowDiagramInteracting || _isGraphInteracting)
            ? const NeverScrollableScrollPhysics()
            : const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Device Information - Full Width
            DeviceInformation(
                goodsId: widget.goodsId,
                email: widget.email,
                status: widget.status),
            const Gap(20),
            // Energy Flow - Full Width
            state.deviceDetail?.deviceType == 'INVERTER'
                ? BlocBuilder<DeviceGraphCubit, DeviceGraphState>(
                    builder: (context, graphState) {
                    return DeviceEnergyFlow(
                      isMobile: false,
                      goodIds: widget.goodsId,
                      email: widget.email,
                      selectedDate: graphState.selectedDate,
                      onInteractionChanged: (isInteracting) {
                        setState(() {
                          _isFlowDiagramInteracting = isInteracting;
                        });
                      },
                    );
                  })
                : BlocBuilder<DeviceBatteryGraphCubit, DeviceBatteryGraphState>(
                    builder: (context, batteryState) {
                    return DeviceEnergyFlow(
                      isMobile: false,
                      goodIds: widget.goodsId,
                      email: widget.email,
                      selectedDate: batteryState.selectedDate,
                      onInteractionChanged: (isInteracting) {
                        setState(() {
                          _isFlowDiagramInteracting = isInteracting;
                        });
                      },
                    );
                  }),
            const Gap(20),
            // Operating Data
            state.deviceDetail?.deviceType == 'INVERTER'
                ? DeviceGraphCard()
                : DeviceBatteryGraphCard(sn: effectiveSn),
            const Gap(20),
          ],
        ),
      ),
    );
  }
}
