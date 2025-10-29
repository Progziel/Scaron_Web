import 'package:elios_app/core/widgets/app_indicator.dart';

import 'package:elios_app/core/widgets/spider_view/energymodel.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphite/graphite.dart';

import '../../../presentation/logic/plant_management/plant_flow_diagram/plant_flow_cubit.dart';
import '../../../presentation/logic/plant_management/plant_flow_diagram/plant_flow_state.dart';
import '../../../presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/plant_flow_device_info.dart';
import '../../styles/app_images.dart';
import '../../styles/app_styles.dart';
import '../../styles/theme/app_color.dart';
import '../../translation/string_keys.dart';
import '../elios_common_card.dart';

class SpiderView extends StatefulWidget {
  final String plantId;

  const SpiderView({super.key, required this.plantId});

  @override
  State<SpiderView> createState() => _SpiderViewState();
}

class _SpiderViewState extends State<SpiderView> {
  final TransformationController _transformationController =
      TransformationController();
  double _scale = 1.0;
  bool _hasAutoScaled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlantFlowCubit>().fetchDeviceList(plantId: widget.plantId);
    });
  }

  @override
  void didUpdateWidget(SpiderView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset scaling when plant changes
    if (oldWidget.plantId != widget.plantId) {
      _hasAutoScaled = false;
    }
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _autoScale(int totalNodeCount, BuildContext context) {
    if (_hasAutoScaled) return;

    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    // More conservative scaling - don't scale too aggressively
    double newScale;
    if (totalNodeCount > 30) {
      newScale = isSmallScreen ? 0.3 : 0.4;
    } else if (totalNodeCount > 25) {
      newScale = isSmallScreen ? 0.35 : 0.45;
    } else if (totalNodeCount > 20) {
      newScale = isSmallScreen ? 0.4 : 0.5;
    } else if (totalNodeCount > 15) {
      newScale = isSmallScreen ? 0.5 : 0.6;
    } else if (totalNodeCount > 10) {
      newScale = isSmallScreen ? 0.6 : 0.75;
    } else if (totalNodeCount > 5) {
      newScale = isSmallScreen ? 0.75 : 0.9;
    } else {
      newScale = 1.0;
    }

    // Apply scale after a small delay to ensure graph is rendered
    Future.delayed(Duration(milliseconds: 100), () {
      if (mounted) {
        _setScale(newScale);
        _hasAutoScaled = true;
      }
    });
  }

  void _zoomIn() {
    final newScale = (_scale + 0.15).clamp(0.25, 2.5);
    _setScale(newScale);
  }

  void _zoomOut() {
    final newScale = (_scale - 0.15).clamp(0.25, 2.5);
    _setScale(newScale);
  }

  void _resetZoom() {
    _hasAutoScaled = false;
    final state = context.read<PlantFlowCubit>().state;
    if (state is PlantFlowLoaded) {
      final nodeInputs = _buildGraphiteNodes(state.rootNode);
      _autoScale(nodeInputs.length, context);
    }
  }

  void _setScale(double targetScale) {
    setState(() {
      _scale = targetScale;
    });
    final newMatrix = Matrix4.identity()..scale(targetScale);
    _transformationController.value = newMatrix;
  }

  String _getIcon(String deviceType) {
    switch (deviceType) {
      case 'INVERTER':
        return AppImages.inverterIcon;
      case 'BATTERY':
        return AppImages.batteryIcon;
      case 'GATEWAY':
        return AppImages.plantIcon;
      case 'PLANT':
        return AppImages.plantIcon;
      default:
        return AppImages.circularLogo;
    }
  }

  Color _getColor(String deviceType) {
    switch (deviceType) {
      case 'INVERTER':
        return AppColors.blue;
      case 'BATTERY':
        return AppColors.greenColor;
      case 'GATEWAY':
        return AppColors.primary;
      case 'PLANT':
        return AppColors.primary;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return BlocBuilder<PlantFlowCubit, PlantFlowState>(
      builder: (context, state) {
        if (state is PlantFlowLoading) {
          return Center(child: AppIndicator());
        }

        // if (state is PlantFlowError) {
        //   return EliosCommonCard(
        //     child: Center(
        //       child: Padding(
        //         padding: const EdgeInsets.all(16.0),
        //         child: Column(
        //           mainAxisAlignment: MainAxisAlignment.center,
        //           children: [
        //             Icon(Icons.error_outline, size: 48, color: AppColors.red),
        //             const SizedBox(height: 16),
        //             Text(
        //               state.message,
        //               style: TextStyle(color: AppColors.red),
        //               textAlign: TextAlign.center,
        //             ),
        //             const SizedBox(height: 16),
        //             NoDataWidget(onTap: (){
        //                context.read<PlantFlowCubit>().fetchDeviceList(
        //                       plantId: widget.plantId,
        //                     );
        //             },)

        //           ],
        //         ),
        //       ),
        //     ),
        //   );
        // }

        if (state is PlantFlowLoaded) {
          final root = state.rootNode;

          if (root.children.isEmpty) {
            _hasAutoScaled = false;
            return _noData();
          }

          final nodeInputs = _buildGraphiteNodes(root);
          final totalNodes = nodeInputs.length;

          // Reset auto-scale flag for new data
          if (!_hasAutoScaled) {
            // Auto-scale after graph is built
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                _autoScale(totalNodes, context);
              }
            });
          }

          // Fixed height - graph box ke andar rahega
          // final graphHeight = isSmallScreen ? 400.0 : 500.0;

          return Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: InteractiveViewer(
                    transformationController: _transformationController,
                    // Chota boundary margin - graph andar hi rahega
                    boundaryMargin: EdgeInsets.all(50),
                    minScale: 0.25,
                    maxScale: 2.5,
                    panEnabled: true,
                    scaleEnabled: true,
                    // IMPORTANT: Clip hard edge - kuch bhi bahar nahi jayega
                    clipBehavior: Clip.hardEdge,
                    // Constrained true - box ke andar hi rahega
                    constrained: true,
                    child: Container(
                      alignment: Alignment.center,
                      child: DirectGraph(
                        list: nodeInputs,
                        centered: true,
                        // Compact sizes taake graph fit ho jaye
                        defaultCellSize: Size(
                          isSmallScreen ? 110.0 : 130.0,
                          isSmallScreen ? 110.0 : 130.0,
                        ),
                        // Adjusted padding
                        cellPadding: EdgeInsets.all(
                          totalNodes > 25
                              ? 25
                              : totalNodes > 20
                              ? 28
                              : totalNodes > 15
                              ? 32
                              : totalNodes > 10
                              ? 35
                              : 25,
                        ),
                        orientation: MatrixOrientation.Horizontal,
          
                        nodeBuilder: (context, node) {
                          final energyNode = _findNode(root, node.id)!;
                          return GestureDetector(
                            onTap: node.id == root.id
                                ? null
                                : () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext dialogContext) =>
                                          PlantDeviceInfoDialog(
                                            node: energyNode,
                                          ),
                                    );
                                  },
                            child: _buildEnergyNodeWidget(
                              energyNode,
                              node.id == root.id,
                              isSmallScreen,
                              totalNodes,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              // Zoom controls
              Positioned(
                bottom: 12,
                right: 12,
                child: Column(
                  children: [
                    InkWell(
                      onTap: _zoomIn,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.7,
                        ),
                        child: Icon(Icons.add, size: 24, color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 8),
                    InkWell(
                      onTap: _resetZoom,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.7,
                        ),
                        child: Icon(
                          Icons.center_focus_strong,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    InkWell(
                      onTap: _zoomOut,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.7,
                        ),
                        child: Icon(
                          Icons.remove,
                          size: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }

        _hasAutoScaled = false;
        return _noData();
      },
    );
  }

  EliosCommonCard _noData() {
    return EliosCommonCard(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImages.noDeviceImg),
            SizedBox(height: 16),
            Text(
              StringKeys.noDevicesFound,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<NodeInput> _buildGraphiteNodes(EnergyNode root) {
    final Map<String, List<String>> edges = <String, List<String>>{};
    final Set<String> allIds = <String>{};

    void build(EnergyNode node, String? parentId) {
      allIds.add(node.id);
      if (parentId != null) {
        edges.putIfAbsent(parentId, () => []).add(node.id);
      }
      for (final child in node.children) {
        build(child, node.id);
      }
    }

    build(root, null);

    final List<NodeInput> result = <NodeInput>[];
    for (final id in allIds) {
      final List<String> nextIds = edges[id] ?? <String>[];
      result.add(
        NodeInput(
          id: id,
          next: nextIds
              .map(
                (outcome) =>
                    EdgeInput(type: EdgeArrowType.one, outcome: outcome),
              )
              .toList(),
        ),
      );
    }

    return result;
  }

  EnergyNode? _findNode(EnergyNode node, String id) {
    if (node.id == id) return node;
    for (var child in node.children) {
      final found = _findNode(child, id);
      if (found != null) return found;
    }
    return null;
  }

  Widget _buildEnergyNodeWidget(
    EnergyNode node,
    bool isCentral,
    bool isSmallScreen,
    int totalNodes,
  ) {
    final Color nodeColor = _getColor(node.deviceType);
    final String nodeIcon = _getIcon(node.deviceType);

    // Compact sizes for better fit
    double baseSize;
    if (totalNodes > 25) {
      baseSize = isSmallScreen ? 70.0 : 85.0;
    } else if (totalNodes > 20) {
      baseSize = isSmallScreen ? 75.0 : 90.0;
    } else if (totalNodes > 15) {
      baseSize = isSmallScreen ? 80.0 : 95.0;
    } else if (totalNodes > 10) {
      baseSize = isSmallScreen ? 85.0 : 105.0;
    } else {
      baseSize = isSmallScreen ? 90.0 : 110.0;
    }

    final double size = isCentral ? baseSize + 20 : baseSize;
    final double iconSize = isCentral
        ? (isSmallScreen ? 24.0 : 28.0)
        : (isSmallScreen ? 18.0 : 22.0);
    final double borderWidth = isCentral ? 2.5 : 1.5;
    final double fontSize = isCentral
        ? (isSmallScreen ? 11.0 : 14.0)
        : (isSmallScreen ? 9.0 : 12.0);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: nodeColor, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: nodeColor.withValues(alpha: 0.2),
            blurRadius: isCentral ? 6 : 3,
            spreadRadius: isCentral ? 1 : 0.5,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            nodeIcon,
            height: iconSize,
            width: iconSize,
            fit: BoxFit.contain,
            color: nodeColor,
          ),
          SizedBox(height: isCentral ? 4 : 2),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              node.label,
              style: AppStyles.body(fontSize: fontSize),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
