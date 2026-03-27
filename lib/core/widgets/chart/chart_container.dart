import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartContainer extends StatelessWidget {
  final ChartAxis primaryXAxis;
  final ChartAxis primaryYAxis;
  final List<CartesianSeries<dynamic, dynamic>> series;
  final ZoomPanBehavior? zoomPanBehavior;
  final GlobalKey<SfCartesianChartState>? chartKey;
  final Legend? legend;
  final double height;
  final List<ChartAxis> axes;
  final EdgeInsets margin;
  final void Function(TrackballArgs)? onTrackballPositionChanging;

  const ChartContainer({
    Key? key,
    required this.primaryXAxis,
    required this.primaryYAxis,
    required this.series,
    this.zoomPanBehavior,
    this.chartKey,
    this.legend,
    this.height = 300,
    this.axes = const <ChartAxis>[],
    this.margin = const EdgeInsets.all(10),
    this.onTrackballPositionChanging,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: SfCartesianChart(
        key: chartKey,
        margin: margin,
        onTrackballPositionChanging: onTrackballPositionChanging,
        primaryXAxis: primaryXAxis,
        primaryYAxis: primaryYAxis,
        axes: axes,
        series: series,
        zoomPanBehavior: zoomPanBehavior,
        plotAreaBorderWidth: 0,
        tooltipBehavior: TooltipBehavior(
          enable: true,
          color: Colors.white,
          borderWidth: 0,
          textStyle: const TextStyle(color: Colors.black),
        ),
        trackballBehavior: TrackballBehavior(
          enable: true,
          activationMode: ActivationMode.singleTap,
          tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
          tooltipSettings: const InteractiveTooltip(
            enable: true,
            borderWidth: 0,
            color: Colors.white,
          ),
        ),
        legend: legend ?? Legend(isVisible: false),
      ),
    );
  }
}
