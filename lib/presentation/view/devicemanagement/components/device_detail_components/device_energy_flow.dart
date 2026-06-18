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
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/widgets/spider_view/animated_flow_path.dart';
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
    // Auto-scale on first render
    if (!_hasAutoScaled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _autoScale(deviceFlow.children.length + 1);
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
                      width: 1000,
                      height: 800,
                      child: _CustomSpiderLayout(
                        deviceFlow: deviceFlow,
                        buildNode: (node, isCenter) {
                          return _buildEnergyNodeWidget(node, isCenter, () {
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
      newScale = 0.5;
    } else if (totalNodeCount > 5) {
      newScale = 0.65;
    } else {
      newScale = 0.8;
    }

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _setScale(newScale);
        _hasAutoScaled = true;
      }
    });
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
      case 'EPS':
        return Colors.brown;
      case 'INVERTER':
        return Colors.teal;
      case 'LOADCONSUMED':
      case 'LOAD':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildEnergyNodeWidget(
      DeviceFlowNode node, bool isCentral, Function() onTap) {
    // Determine if backend returned 'null' for value parameters dynamically
    bool isNullValue = false;
    if (!isCentral && node.value != null) {
      String firstPart = node.value!.split('-').first.trim().toLowerCase();
      if (firstPart == 'null') {
        isNullValue = true;
      }
    }

    final Color nodeColor =
        isNullValue ? Colors.grey : _getColorForType(node.deviceType);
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
            if (!isCentral &&
                node.value != null &&
                node.value!.isNotEmpty &&
                !isNullValue) ...[
              const SizedBox(height: 2),
              ...node.value!.split('-').map((part) {
                String trimmed = part.trim();
                if (trimmed.isEmpty) return const SizedBox.shrink();

                String displayText = trimmed;
                if (!trimmed.contains('%') &&
                    !trimmed.toUpperCase().contains('W')) {
                  double? parsed = double.tryParse(trimmed);
                  if (parsed != null) {
                    if (parsed == parsed.roundToDouble()) {
                      displayText = '${parsed.toInt()} W';
                    } else {
                      displayText = '${parsed.toStringAsFixed(1)} W';
                    }
                  } else {
                    displayText = '$trimmed W';
                  }
                }

                return Text(
                  displayText,
                  style: TextStyle(
                    fontSize: fontSize - 2,
                    fontWeight: FontWeight.bold,
                    color: nodeColor,
                  ),
                );
              }),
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
      case 'EPS':
        return Icons.offline_bolt_outlined;
      case 'INVERTER':
        return Icons.bolt;
      case 'LOADCONSUMED':
      case 'LOAD':
        return Icons.home;
      default:
        return Icons.device_unknown;
    }
  }
}

class DeviceFlowNode {
  final String id;
  final String deviceType;
  final String? value;

  DeviceFlowNode({
    required this.id,
    required this.deviceType,
    this.value,
  });
}

class _CustomSpiderLayout extends StatelessWidget {
  final DeviceFlowModel deviceFlow;
  final Widget Function(DeviceFlowNode node, bool isCentral) buildNode;

  const _CustomSpiderLayout({
    required this.deviceFlow,
    required this.buildNode,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, DeviceFlowNode> nodes = {};
    for (var child in deviceFlow.children) {
      if (child.deviceType.toUpperCase() != 'INVERTER') {
        nodes[child.deviceType.toUpperCase()] = DeviceFlowNode(
          id: child.id,
          deviceType: child.deviceType,
          value: child.value,
        );
      }
    }

    final inverterNode =
        DeviceFlowNode(id: deviceFlow.id, deviceType: deviceFlow.deviceType);

    final double width = 1000;
    final double height = 800;
    final Offset invPos = Offset(width / 2, height * 0.35);

    final Map<String, Offset> positions = {
      'PV': Offset(width * 0.15, height * 0.35),
      'GRID': Offset(width * 0.85, height * 0.35),
      'BATTERY': Offset(width / 2, height * 0.8),
      'LOAD': Offset(width * 0.8, height * 0.8),
      'LOADCONSUMED': Offset(width * 0.8, height * 0.8),
      'EPS': Offset(width * 0.2, height * 0.8),
      'GENERATOR': Offset(width * 0.2, height * 0.8),
      'INVERTER': Offset(
          width * 0.5, height * 0.6), // Just in case an Inverter child exists
    };

    String batteryDir =
        (deviceFlow.meta?['batteryDirection']?.toString() ?? 'charge')
            .toLowerCase();
    String gridDir = (deviceFlow.meta?['gridDirection']?.toString() ?? 'import')
        .toLowerCase();

    List<Widget> children = [];

    // Draw animated lines
    nodes.forEach((key, node) {
      final pos = positions[key] ??
          Offset(width * 0.5 + (nodes.keys.toList().indexOf(key)) * 100,
              height * 0.5);

      Offset startPos = invPos;
      Offset endPos = pos;

      // Logic to reverse animation dots based on directional definitions
      if (key == 'GRID' && gridDir == 'import') {
        startPos = pos;
        endPos = invPos;
      } else if (key == 'BATTERY' && batteryDir == 'discharge') {
        startPos = pos;
        endPos = invPos;
      } else if (key == 'PV') {
        startPos = pos;
        endPos = invPos;
      }

      bool isActive = false;
      if (node.value != null && node.value!.trim().isNotEmpty) {
        String firstPart = node.value!.split('-').first.trim().toLowerCase();
        double? val = double.tryParse(firstPart);
        if (val != null && val > 0.0) {
          isActive = true;
        }
      }

      Color lineColor = isActive ? Colors.green : Colors.grey;

      children.add(
        Positioned.fill(
          child: AnimatedFlowLinePainter(
            start: startPos,
            end: endPos,
            color: lineColor,
            strokeWidth: 2.5,
            duration: const Duration(milliseconds: 2500),
            isAnimating: isActive,
          ),
        ),
      );
    });

    Widget buildPositionedNode(
        Offset pos, DeviceFlowNode node, bool isCentral) {
      final double size = isCentral ? 130.0 : 110.0;
      return Positioned(
        left: pos.dx - size / 2,
        top: pos.dy - size / 2,
        child: buildNode(node, isCentral),
      );
    }

    // Attach positioned widget circles over the lines
    nodes.forEach((key, node) {
      final pos = positions[key] ??
          Offset(width * 0.5 + (nodes.keys.toList().indexOf(key)) * 100,
              height * 0.5);
      children.add(buildPositionedNode(pos, node, false));
    });

    children.add(buildPositionedNode(invPos, inverterNode, true));

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: children,
      ),
    );
  }
}
