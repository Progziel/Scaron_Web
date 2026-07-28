import 'dart:async';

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
import '../../logic/device_detail/device_graph/device_graph_cubit.dart';
import '../../logic/device_detail/device_graph/device_graph_state.dart';
import 'device_graph/battery_graph_view.dart' show DeviceBatteryGraphCard;
import 'device_graph/device_graph_view.dart';
import '../../logic/device_detail/device_graph/battery_monthly_graph_cubit.dart';
import 'device_graph/battery_monthly_graph_view.dart';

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
  Timer? _refreshTimer;
  BuildContext? _providersContext;

  @override
  void initState() {
    super.initState();
    _refreshTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      _refreshAllGraphs();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  void _refreshAllGraphs() {
    final context = _providersContext;
    if (!mounted || context == null) return;
    final bool isCurrent = ModalRoute.of(context)?.isCurrent ?? true;
    if (!isCurrent) return;

    try {
      final graphCubit = context.read<DeviceGraphCubit>();
      graphCubit.fetchDeviceGraph(
        timePeriod: graphCubit.state.selectedTimePeriod,
        date: graphCubit.state.selectedDate,
      );
    } catch (_) {}

    try {
      final batteryGraphCubit = context.read<DeviceBatteryGraphCubit>();
      batteryGraphCubit.fetchBatteryGraph(
        date: batteryGraphCubit.state.selectedDate,
      );
    } catch (_) {}

    try {
      final generatorCubit = context.read<DeviceGeneratorCubit>();
      generatorCubit.getDeviceDetailByGoodsId();
    } catch (_) {}

    try {
      final batteryMonthlyGraphCubit =
          context.read<DeviceBatteryMonthlyGraphCubit>();
      batteryMonthlyGraphCubit.fetchBatteryGraph(
        date: batteryMonthlyGraphCubit.state.selectedDate,
        period: batteryMonthlyGraphCubit.state.period,
      );
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleStart: (_) {
        if (!_isFlowDiagramInteracting && !_isGraphInteracting) {}
      },
      onScaleUpdate: (_) {
        if (!_isFlowDiagramInteracting && !_isGraphInteracting) {}
      },
      onScaleEnd: (_) {},
      behavior: HitTestBehavior.translucent,
      child: BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
        builder: (context, state) {
          if (state.isLoading) {
            return EliosResponsiveness(
              mobile: const DeviceDetailMobileShimmer(),
              desktop: const DeviceDetailShimmer(),
            );
          }

          if (state.errorMessage != null && state.deviceDetail == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        color: Colors.red, size: 48),
                    const Gap(16),
                    Text(
                      'Failed to load device details',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Gap(8),
                    Text(
                      state.errorMessage!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const Gap(24),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<DeviceDetailCubit>()
                            .getDeviceDetailByGoodsId();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Move MultiBlocProvider here so sub-cubits are only created once data is ready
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
                      goodsId: widget.goodsId, email: widget.email)),
              BlocProvider(
                  key: ValueKey('battery_monthly_graph_$effectiveSn'),
                  create: (context) => DeviceBatteryMonthlyGraphCubit(
                      sn: effectiveSn.isNotEmpty
                          ? effectiveSn
                          : widget.goodsId))
            ],
            child: Builder(
              builder: (providersContext) {
                _providersContext = providersContext;
                return _buildContent(state, effectiveSn);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(DeviceDetailState state, String effectiveSn) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        physics: (_isFlowDiagramInteracting || _isGraphInteracting)
            ? const NeverScrollableScrollPhysics()
            : const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            state.deviceDetail?.deviceType == 'INVERTER'
                ? DeviceGraphCard()
                : DeviceBatteryGraphCard(sn: effectiveSn),
            const SizedBox(height: 16),
            DeviceInformation(
                goodsId: widget.goodsId,
                email: widget.email,
                status: widget.status),
            if ((state.deviceDetail?.deviceType ?? '').toUpperCase() ==
                'INVERTER') ...[
              const SizedBox(height: 16),
              BlocBuilder<DeviceGraphCubit, DeviceGraphState>(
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
              }),
            ] else if ((state.deviceDetail?.deviceType ?? '').toUpperCase() !=
                'INVERTER') ...[
              const SizedBox(height: 16),
              DeviceBatteryMonthlyGraphCard(sn: effectiveSn),
            ],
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
            state.deviceDetail?.deviceType == 'INVERTER'
                ? DeviceGraphCard()
                : DeviceBatteryGraphCard(sn: effectiveSn),
            const Gap(20),
            DeviceInformation(
                goodsId: widget.goodsId,
                email: widget.email,
                status: widget.status),
            if ((state.deviceDetail?.deviceType ?? '').toUpperCase() ==
                'INVERTER') ...[
              const Gap(20),
              BlocBuilder<DeviceGraphCubit, DeviceGraphState>(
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
              }),
            ] else if ((state.deviceDetail?.deviceType ?? '').toUpperCase() !=
                'INVERTER') ...[
              const Gap(20),
              DeviceBatteryMonthlyGraphCard(sn: effectiveSn),
            ],
          ],
        ),
      ),
    );
  }
}
