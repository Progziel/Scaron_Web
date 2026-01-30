import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/utils/date_helpers.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/data/models/device_model/device_flow_model.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphite/graphite.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/widgets/spider_view/no_data_flow_diagram.dart';
import 'device_generator_detail_dialog.dart';

class DeviceEnergyFlow extends StatefulWidget {
  final bool isMobile;
  final String goodIds;
  final String email;
  final String? selectedDate;
  final ValueChanged<bool>? onInteractionChanged;
  const DeviceEnergyFlow({
    super.key,
    required this.isMobile,
    required this.goodIds,
    required this.email,
    this.selectedDate,
    this.onInteractionChanged,
  });

  @override
  State<DeviceEnergyFlow> createState() => _DeviceEnergyFlowState();
}

class _DeviceEnergyFlowState extends State<DeviceEnergyFlow> {
  final TransformationController _transformationController =
      TransformationController();
  double _scale = 1.0;
  bool _hasAutoScaled = false;
  bool _isInteracting = false;
  bool _isHovering = false;

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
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
    _setScale(1.0);
  }

  void _setScale(double targetScale) {
    setState(() {
      _scale = targetScale;
    });
    final newMatrix = Matrix4.identity()..scale(targetScale);
    _transformationController.value = newMatrix;
  }

  // String _formatSelectedDate(String? dateStr) {
  //   if (dateStr == null || dateStr.isEmpty) return '';
  //   try {
  //     // Handle different date formats: YYYY-MM-DD, YYYY-MM, YYYY
  //     if (dateStr.contains('-')) {
  //       final parts = dateStr.split('-');
  //       if (parts.length == 3) {
  //         // Full date: YYYY-MM-DD
  //         final date = DateTime.parse(dateStr);
  //         return DateFormat('MMM d, yyyy').format(date);
  //       } else if (parts.length == 2) {
  //         // Month: YYYY-MM
  //         final date = DateTime.parse('$dateStr-01');
  //         return DateFormat('MMM yyyy').format(date);
  //       }
  //     }
  //     // Year only: YYYY
  //     return dateStr;
  //   } catch (e) {
  //     return dateStr;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final deviceFlow = state.deviceFlow;
        final deviceDetail = state.deviceDetail;
        // Show loading if deviceDetail exists but deviceFlow is still null (being fetched)
        final bool isLoadingFlow = deviceDetail != null && deviceFlow == null;

        return EliosContainerLayout(
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Energy Flow', style: AppStyles.subHeading2()),
                    Row(
                      children: [
                        EliosPngAsset(image: AppImages.clock),
                        const SizedBox(width: 8),
                        BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
                          builder: (context, state) {
                            // if (widget.selectedDate != null &&
                            //     widget.selectedDate!.isNotEmpty) {
                            //   return Text(
                            //       _formatSelectedDate(widget.selectedDate),
                            //       style: AppStyles.body());
                            // }
                            String time = '';
                            final lastUpdate = state
                                    .deviceDetail?.currentDate ??
                                state.deviceDetail?.deviceOverview?.lastUpdate;
                            if (lastUpdate != null && lastUpdate != 'null') {
                              try {
                                time = DateHelpers.formatTime(lastUpdate);
                              } catch (e) {
                                time = DateHelpers.formatTime(
                                    DateTime.now().toString());
                              }
                            } else {
                              time = DateHelpers.formatTime(
                                  DateTime.now().toString());
                            }
                            return Text(time, style: AppStyles.body());
                          },
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 30),
                widget.isMobile
                    ? SizedBox(
                        height: 500,
                        child: isLoadingFlow
                            ? const Center(child: AppIndicator())
                            : deviceFlow == null
                                ? NoDataFlowDiagram()
                                : _buildFlowDiagram(deviceFlow,
                                    goodIds: widget.goodIds,
                                    email: widget.email),
                      )
                    : SizedBox(
                        height: height * 0.65,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: isLoadingFlow
                              ? const Center(child: AppIndicator())
                              : deviceFlow == null
                                  ? NoDataFlowDiagram()
                                  : _buildFlowDiagram(deviceFlow,
                                      goodIds: widget.goodIds,
                                      email: widget.email),
                        ),
                      ),
                const SizedBox(height: 20),
                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: _zoomIn,
                      child: _buildActionButton(Icons.add, AppColors.primary),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: _resetZoom,
                      child: _buildActionButton(
                          Icons.center_focus_strong_outlined,
                          AppColors.primary),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: _zoomOut,
                      child:
                          _buildActionButton(Icons.remove, AppColors.primary),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButton(IconData icon, Color color) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }

  Widget _buildFlowDiagram(DeviceFlowModel deviceFlow,
      {required String goodIds, required String email}) {
    // Build NodeInput list for DirectGraph
    final nodeInputs = _buildGraphiteNodes(deviceFlow);

    // Auto-scale on first render
    if (!_hasAutoScaled && nodeInputs.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _autoScale(nodeInputs.length);
        }
      });
    }

    return MouseRegion(
      // Track when mouse is over the diagram area
      onEnter: (_) {
        setState(() {
          _isHovering = true;
        });
        widget.onInteractionChanged?.call(true);
      },
      onExit: (_) {
        setState(() {
          _isHovering = false;
          _isInteracting = false;
        });
        widget.onInteractionChanged?.call(false);
      },
      child: Listener(
        // Intercept pointer events to prevent browser/page zoom
        onPointerDown: (event) {
          setState(() {
            _isInteracting = true;
          });
          widget.onInteractionChanged?.call(true);
        },
        onPointerMove: (event) {
          if (event.buttons != 0) {
            // Only if pointer is pressed
            setState(() {
              _isInteracting = true;
            });
            widget.onInteractionChanged?.call(true);
          }
        },
        onPointerUp: (event) {
          Future.delayed(const Duration(milliseconds: 200), () {
            if (mounted && !_isHovering) {
              setState(() {
                _isInteracting = false;
              });
              widget.onInteractionChanged?.call(false);
            }
          });
        },
        onPointerCancel: (event) {
          setState(() {
            _isInteracting = false;
          });
          widget.onInteractionChanged?.call(false);
        },
        // Intercept wheel/scroll events to prevent browser zoom
        onPointerSignal: (event) {
          // When hovering over diagram, consume all scroll events to prevent page zoom
          if (_isHovering) {
            // Mark the event as handled to prevent browser zoom
            // This prevents Ctrl+Wheel or trackpad pinch from zooming the entire page
            setState(() {
              _isInteracting = true;
            });
            widget.onInteractionChanged?.call(true);
            // Reset after a delay
            Future.delayed(const Duration(milliseconds: 300), () {
              if (mounted && !_isHovering) {
                setState(() {
                  _isInteracting = false;
                });
                widget.onInteractionChanged?.call(false);
              }
            });
            // Consume the event to prevent it from propagating to page scroll
            return;
          }
        },
        child: GestureDetector(
          // Absorb scale gestures (pinch zoom) to prevent page zoom
          onScaleStart: (details) {
            setState(() {
              _isInteracting = true;
            });
            widget.onInteractionChanged?.call(true);
          },
          onScaleUpdate: (details) {
            // Consume scale gestures - prevents browser zoom
            setState(() {
              _isInteracting = true;
            });
            widget.onInteractionChanged?.call(true);
          },
          onScaleEnd: (details) {
            Future.delayed(const Duration(milliseconds: 200), () {
              if (mounted) {
                setState(() {
                  _isInteracting = false;
                });
                widget.onInteractionChanged?.call(false);
              }
            });
          },
          behavior: HitTestBehavior.opaque,
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              // Block scroll notifications when NOT hovering/interacting
              // This prevents page scroll from affecting the diagram
              // When hovering/interacting, allow scroll within diagram but consume to prevent page scroll
              if (!_isHovering && !_isInteracting) {
                return true; // Block all scrolls when not over diagram
              }
              // When hovering/interacting, consume to prevent page scroll but allow diagram zoom
              return true; // Always consume to prevent page scroll
            },
            child: NotificationListener<OverscrollNotification>(
              onNotification: (notification) {
                // Block overscroll from outside when not interacting
                if (!_isHovering && !_isInteracting) {
                  return true;
                }
                return true; // Always consume
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: InteractiveViewer(
                    transformationController: _transformationController,
                    boundaryMargin: const EdgeInsets.all(50),
                    minScale: 0.25,
                    maxScale: 2.5,
                    panEnabled: _isHovering ||
                        _isInteracting, // Only allow pan when hovering/interacting
                    scaleEnabled: _isHovering ||
                        _isInteracting, // Only allow scale when hovering/interacting
                    clipBehavior: Clip.hardEdge,
                    constrained: true,
                    onInteractionStart: (details) {
                      setState(() {
                        _isInteracting = true;
                      });
                      widget.onInteractionChanged?.call(true);
                    },
                    onInteractionUpdate: (details) {
                      setState(() {
                        _isInteracting = true;
                      });
                      widget.onInteractionChanged?.call(true);
                    },
                    onInteractionEnd: (details) {
                      Future.delayed(const Duration(milliseconds: 200), () {
                        if (mounted) {
                          setState(() {
                            _isInteracting = false;
                          });
                          widget.onInteractionChanged?.call(false);
                        }
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      child: DirectGraph(
                        list: nodeInputs,
                        centered: true,
                        defaultCellSize: const Size(130.0, 130.0),
                        cellPadding: const EdgeInsets.all(35),
                        orientation: MatrixOrientation.Vertical,
                        nodeBuilder: (context, node) {
                          final deviceNode = _findNode(deviceFlow, node.id);
                          if (deviceNode == null)
                            return const SizedBox.shrink();

                          final isCenter = node.id == deviceFlow.id;
                          return _buildEnergyNodeWidget(deviceNode, isCenter,
                              () {
                            showDialog(
                              context: context,
                              builder: (_) => GeneratorQuickDetailDialog(
                                goodsId: widget.goodIds,
                                email: widget.email,
                                onViewFull: () {
                                  Navigator.of(context).pop();
                                  AppNavigation.pushNamed(
                                    RouteName.generatorinfo,
                                    extra: {
                                      'goodsId': widget.goodIds,
                                      'email': widget.email,
                                    },
                                  );
                                },
                              ),
                            );
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _autoScale(int totalNodeCount) {
    if (_hasAutoScaled) return;

    double newScale;
    if (totalNodeCount > 10) {
      newScale = 0.75;
    } else if (totalNodeCount > 5) {
      newScale = 0.9;
    } else {
      newScale = 1.0;
    }

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _setScale(newScale);
        _hasAutoScaled = true;
      }
    });
  }

  List<NodeInput> _buildGraphiteNodes(DeviceFlowModel deviceFlow) {
    final Map<String, List<String>> edges = <String, List<String>>{};
    final Set<String> allIds = <String>{};

    // Add center node (INVERTER)
    allIds.add(deviceFlow.id);

    // Add all children and create edges
    for (var child in deviceFlow.children) {
      allIds.add(child.id);
      edges.putIfAbsent(deviceFlow.id, () => []).add(child.id);
    }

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

  DeviceFlowNode? _findNode(DeviceFlowModel deviceFlow, String id) {
    if (deviceFlow.id == id) {
      return DeviceFlowNode(
        id: deviceFlow.id,
        deviceType: deviceFlow.deviceType,
        value: null, // Center node doesn't have a value
      );
    }

    for (var child in deviceFlow.children) {
      if (child.id == id) {
        return DeviceFlowNode(
          id: child.id,
          deviceType: child.deviceType,
          value: child.value,
        );
      }
    }

    return null;
  }

  Color _getColorForType(String deviceType) {
    switch (deviceType.toUpperCase()) {
      case 'PV':
        return Colors.orange;
      case 'GRID':
        return Colors.blue;
      case 'BATTERY':
        return Colors.green;
      case 'GENERATOR':
        return Colors.purple;
      case 'LOADCONSUMED':
      case 'LOAD':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildEnergyNodeWidget(
      DeviceFlowNode node, bool isCentral, Function() onTap) {
    final Color nodeColor = _getColorForType(node.deviceType);
    final IconData nodeIcon = _getIconForType(node.deviceType);

    final double size = isCentral ? 130.0 : 110.0;
    final double iconSize = isCentral ? 28.0 : 22.0;
    final double borderWidth = isCentral ? 2.5 : 1.5;
    final double fontSize = isCentral ? 14.0 : 12.0;

    return InkWell(
      onTap: node.deviceType == 'Generator' ? onTap : null,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: nodeColor, width: borderWidth),
          boxShadow: [
            BoxShadow(
              color: nodeColor.withOpacity(0.2),
              blurRadius: isCentral ? 6 : 3,
              spreadRadius: isCentral ? 1 : 0.5,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(nodeIcon, color: nodeColor, size: iconSize),
            SizedBox(height: isCentral ? 4 : 2),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                node.deviceType.toUpperCase(),
                style: AppStyles.body(fontSize: fontSize),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!isCentral && node.value != null) ...[
              const SizedBox(height: 2),
              Text(
                '${node.value!.toStringAsFixed(1)} kW',
                style: TextStyle(
                  fontSize: fontSize - 2,
                  fontWeight: FontWeight.bold,
                  color: nodeColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type.toUpperCase()) {
      case 'PV':
        return Icons.wb_sunny;
      case 'GRID':
        return Icons.power;
      case 'BATTERY':
        return Icons.battery_charging_full;
      case 'GENERATOR':
        return Icons.settings_input_component;
      case 'LOADCONSUMED':
      case 'LOAD':
        return Icons.home;
      default:
        return Icons.device_unknown;
    }
  }
}

// Helper class to represent a device flow node
class DeviceFlowNode {
  final String id;
  final String deviceType;
  final double? value;

  DeviceFlowNode({
    required this.id,
    required this.deviceType,
    this.value,
  });
}
