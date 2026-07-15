import 'dart:math' as math;
import 'dart:ui';

import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/spider_view/energymodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../presentation/logic/plant_management/plant_flow_diagram/plant_flow_cubit.dart';
import '../../../presentation/logic/plant_management/plant_flow_diagram/plant_flow_state.dart';
import '../../../presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/plant_flow_device_info.dart';
import '../../styles/app_images.dart';
import '../../styles/app_styles.dart';
import '../../styles/theme/app_color.dart';
import '../../translation/string_keys.dart';
import '../elios_common_card.dart';

/// Internal layout model: a node placed at a computed (x, y) position,
/// tagged with which side of the tree it belongs to.
class _PlacedNode {
  final EnergyNode node;
  final Offset center;
  final double size;
  final bool isRoot;

  _PlacedNode({
    required this.node,
    required this.center,
    required this.size,
    required this.isRoot,
  });
}

class _Edge {
  final Offset start;
  final Offset end;
  final Color color;

  _Edge({required this.start, required this.end, required this.color});
}

class SpiderView extends StatefulWidget {
  final String plantId;

  const SpiderView({super.key, required this.plantId});

  @override
  State<SpiderView> createState() => _SpiderViewState();
}

class _SpiderViewState extends State<SpiderView>
    with SingleTickerProviderStateMixin {
  final TransformationController _transformationController =
      TransformationController();
  double _scale = 1.0;
  bool _hasAutoScaled = false;

  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlantFlowCubit>().fetchDeviceList(plantId: widget.plantId);
    });
  }

  @override
  void didUpdateWidget(SpiderView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.plantId != widget.plantId) {
      _hasAutoScaled = false;
    }
  }

  @override
  void dispose() {
    _transformationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _autoScale(int totalNodeCount, BuildContext context) {
    if (_hasAutoScaled) return;

    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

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

    Future.delayed(const Duration(milliseconds: 100), () {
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
      final total = _countNodes(state.rootNode);
      _autoScale(total, context);
    }
  }

  void _setScale(double targetScale) {
    setState(() {
      _scale = targetScale;
    });
    final newMatrix = Matrix4.identity()..scale(targetScale);
    _transformationController.value = newMatrix;
  }

  int _countNodes(EnergyNode node) {
    int count = 1;
    for (final child in node.children) {
      count += _countNodes(child);
    }
    return count;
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

  bool _isOnline(EnergyNode node) {
    if (node.lastCallTime == null) return false;
    final lastCall = DateTime.tryParse(node.lastCallTime!);
    if (lastCall == null) return false;
    return DateTime.now().toUtc().difference(lastCall.toUtc()) <
        const Duration(minutes: 15);
  }

  /// Splits root.children into a left branch (inverters + anything that
  /// isn't a battery) and a right branch (batteries). Each branch keeps
  /// its own sub-tree, so nested children stack under their parent within
  /// the same column.
  ({List<EnergyNode> left, List<EnergyNode> right}) _splitBranches(
    EnergyNode root,
  ) {
    final left = <EnergyNode>[];
    final right = <EnergyNode>[];
    for (final child in root.children) {
      if (child.deviceType == 'BATTERY') {
        right.add(child);
      } else {
        left.add(child);
      }
    }
    return (left: left, right: right);
  }

  /// Flattens a branch's subtree into an ordered list of (node, depth)
  /// so nested children render slightly indented below their parent.
  List<(EnergyNode, int)> _flattenBranch(List<EnergyNode> topNodes) {
    final result = <(EnergyNode, int)>[];
    void walk(EnergyNode node, int depth) {
      result.add((node, depth));
      for (final child in node.children) {
        walk(child, depth + 1);
      }
    }

    for (final n in topNodes) {
      walk(n, 0);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return BlocBuilder<PlantFlowCubit, PlantFlowState>(
      builder: (context, state) {
        if (state is PlantFlowLoading) {
          return const Center(child: AppIndicator());
        }

        if (state is PlantFlowLoaded) {
          final root = state.rootNode;

          if (root.children.isEmpty) {
            _hasAutoScaled = false;
            return _noData();
          }

          final totalNodes = _countNodes(root);

          if (!_hasAutoScaled) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                _autoScale(totalNodes, context);
              }
            });
          }

          return Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: ClipRect(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return InteractiveViewer(
                            transformationController: _transformationController,
                            boundaryMargin: const EdgeInsets.all(80),
                            minScale: 0.25,
                            maxScale: 2.5,
                            panEnabled: true,
                            scaleEnabled: true,
                            clipBehavior: Clip.hardEdge,
                            constrained: false,
                            child: _buildTreeCanvas(
                              root,
                              isSmallScreen,
                              totalNodes,
                              constraints.maxWidth,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Center(child: _buildZoomPill()),
              ),
            ],
          );
        }

        _hasAutoScaled = false;
        return _noData();
      },
    );
  }

  /// Builds the full org-chart canvas: root at top-center, left column
  /// (inverters/other) and right column (batteries), joined with curved
  /// connectors.
  Widget _buildTreeCanvas(
    EnergyNode root,
    bool isSmallScreen,
    int totalNodes,
    double viewportWidth,
  ) {
    final branches = _splitBranches(root);
    final leftFlat = _flattenBranch(branches.left);
    final rightFlat = _flattenBranch(branches.right);

    // Node sizing mirrors the previous density-based scaling.
    double baseSize;
    if (totalNodes > 25) {
      baseSize = isSmallScreen ? 68.0 : 82.0;
    } else if (totalNodes > 20) {
      baseSize = isSmallScreen ? 74.0 : 88.0;
    } else if (totalNodes > 15) {
      baseSize = isSmallScreen ? 80.0 : 94.0;
    } else if (totalNodes > 10) {
      baseSize = isSmallScreen ? 86.0 : 102.0;
    } else {
      baseSize = isSmallScreen ? 92.0 : 108.0;
    }

    final double rootSize = baseSize + 24;
    final double verticalGap = baseSize * 0.85;
    final double columnIndent = baseSize * 0.55;
    final double horizontalGap = baseSize * 1.35;
    const double topPadding = 40;
    const double trunkGap = 56;
    const double sidePadding = 40;

    final int maxRows = math.max(leftFlat.length, rightFlat.length);
    final double contentHeight = topPadding +
        rootSize +
        trunkGap +
        (maxRows == 0 ? 0 : maxRows * (baseSize + verticalGap)) +
        60;

    // Widest reach on either side (accounting for depth indent).
    double leftReach = 0;
    for (final (_, depth) in leftFlat) {
      leftReach = math.max(leftReach, horizontalGap + depth * columnIndent);
    }
    double rightReach = 0;
    for (final (_, depth) in rightFlat) {
      rightReach = math.max(rightReach, horizontalGap + depth * columnIndent);
    }

    final double halfWidth =
        math.max(leftReach, rightReach) + baseSize / 2 + sidePadding;
    final double canvasWidth = math.max(viewportWidth, halfWidth * 2);
    final double centerX = canvasWidth / 2;

    final List<_PlacedNode> placed = [];
    final List<_Edge> edges = [];

    final rootCenter = Offset(centerX, topPadding + rootSize / 2);
    placed.add(_PlacedNode(
      node: root,
      center: rootCenter,
      size: rootSize,
      isRoot: true,
    ));

    void placeBranch(List<(EnergyNode, int)> flat, bool onRight) {
      double y = topPadding + rootSize + trunkGap;
      // Track last placed node per depth to connect nested children to
      // their direct parent rather than always to the root.
      final Map<String, Offset> centerById = {};
      final Map<String, double> sizeById = {};

      for (final (node, depth) in flat) {
        final double x = centerX +
            (onRight ? 1 : -1) * (horizontalGap + depth * columnIndent);
        final center = Offset(x, y + baseSize / 2);
        placed.add(_PlacedNode(
          node: node,
          center: center,
          size: baseSize,
          isRoot: false,
        ));
        centerById[node.id] = center;
        sizeById[node.id] = baseSize;

        final color = _getColor(node.deviceType);
        if (depth == 0) {
          edges.add(_Edge(
            start: Offset(rootCenter.dx, rootCenter.dy + rootSize / 2),
            end: Offset(center.dx, center.dy - baseSize / 2),
            color: color,
          ));
        } else {
          // Connect to parent: find nearest previous node with depth - 1.
          final parentIndex = flat.indexOf((node, depth));
          EnergyNode? parent;
          for (int i = parentIndex - 1; i >= 0; i--) {
            if (flat[i].$2 == depth - 1) {
              parent = flat[i].$1;
              break;
            }
          }
          if (parent != null && centerById.containsKey(parent.id)) {
            final parentCenter = centerById[parent.id]!;
            final parentSize = sizeById[parent.id]!;
            edges.add(_Edge(
              start: Offset(
                parentCenter.dx,
                parentCenter.dy + parentSize / 2,
              ),
              end: Offset(center.dx, center.dy - baseSize / 2),
              color: color,
            ));
          }
        }

        y += baseSize + verticalGap;
      }
    }

    placeBranch(leftFlat, false);
    placeBranch(rightFlat, true);

    return SizedBox(
      width: canvasWidth,
      height: contentHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Connectors drawn first so nodes render on top.
          Positioned.fill(
            child: CustomPaint(
              painter: _TreeConnectorPainter(edges: edges),
            ),
          ),
          for (final p in placed)
            Positioned(
              left: p.center.dx - p.size / 2,
              top: p.center.dy - p.size / 2,
              width: p.size,
              height: p.size,
              child: GestureDetector(
                onTap: p.isRoot
                    ? null
                    : () {
                        showDialog(
                          context: context,
                          builder: (BuildContext dialogContext) =>
                              PlantDeviceInfoDialog(node: p.node),
                        );
                      },
                child: _buildEnergyNodeWidget(
                  p.node,
                  p.isRoot,
                  isSmallScreen,
                  totalNodes,
                  p.size,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildZoomPill() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.15),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _pillButton(icon: Icons.remove, onTap: _zoomOut),
              _pillDivider(),
              _pillButton(
                icon: Icons.center_focus_strong_rounded,
                onTap: _resetZoom,
                highlighted: true,
              ),
              _pillDivider(),
              _pillButton(icon: Icons.add, onTap: _zoomIn),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pillDivider() {
    return Container(
      width: 1,
      height: 22,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: AppColors.primary.withValues(alpha: 0.12),
    );
  }

  Widget _pillButton({
    required IconData icon,
    required VoidCallback onTap,
    bool highlighted = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: highlighted
                ? LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.75),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
          ),
          child: Icon(
            icon,
            size: 20,
            color: highlighted ? Colors.white : AppColors.primary,
          ),
        ),
      ),
    );
  }

  EliosCommonCard _noData() {
    return EliosCommonCard(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImages.noDeviceImg),
            const SizedBox(height: 16),
            Text(
              StringKeys.noDevicesFound,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[500],
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnergyNodeWidget(
    EnergyNode node,
    bool isCentral,
    bool isSmallScreen,
    int totalNodes,
    double size,
  ) {
    final Color nodeColor = _getColor(node.deviceType);
    final String nodeIcon = _getIcon(node.deviceType);
    final bool online = _isOnline(node);

    final double iconSize = isCentral
        ? (isSmallScreen ? 26.0 : 30.0)
        : (isSmallScreen ? 20.0 : 24.0);
    final double fontSize = isCentral
        ? (isSmallScreen ? 14.0 : 16.0)
        : (isSmallScreen ? 12.0 : 14.0);

    Widget nodeCircle = Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(isCentral ? 4 : 3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            nodeColor.withValues(alpha: 0.9),
            nodeColor.withValues(alpha: 0.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: nodeColor.withValues(alpha: 0.35),
            blurRadius: isCentral ? 18 : 10,
            spreadRadius: isCentral ? 1 : 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: iconSize + 16,
              height: iconSize + 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: nodeColor.withValues(alpha: 0.08),
              ),
              alignment: Alignment.center,
              child: Image.asset(
                nodeIcon,
                height: iconSize,
                width: iconSize,
                fit: BoxFit.contain,
                color: nodeColor,
              ),
            ),
            SizedBox(height: isCentral ? 4 : 2),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                node.label,
                style: AppStyles.body(fontSize: fontSize).copyWith(
                  fontWeight: isCentral ? FontWeight.w700 : FontWeight.w500,
                  color: Colors.grey[800],
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );

    if (isCentral) {
      nodeCircle = AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final t = _pulseController.value;
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: nodeColor.withValues(alpha: 0.25 - (0.15 * t)),
                  blurRadius: 16 + (10 * t),
                  spreadRadius: 2 + (4 * t),
                ),
              ],
            ),
            child: child,
          );
        },
        child: nodeCircle,
      );
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        nodeCircle,
        // Positioned(
        //   right: size * 0.04,
        //   top: size * 0.04,
        //   child: Container(
        //     width: isCentral ? 14 : 12,
        //     height: isCentral ? 14 : 12,
        //     decoration: BoxDecoration(
        //       shape: BoxShape.circle,
        //       color: online ? AppColors.greenColor : Colors.grey[400],
        //       border: Border.all(color: Colors.white, width: 2),
        //       boxShadow: online
        //           ? [
        //               BoxShadow(
        //                 color: AppColors.greenColor.withValues(alpha: 0.6),
        //                 blurRadius: 4,
        //                 spreadRadius: 0.5,
        //               ),
        //             ]
        //           : null,
        //     ),
        //   ),
        // ),
      ],
    );
  }
}

/// Paints smooth S-curve connectors between parent and child nodes,
/// replacing graphite's right-angle elbow edges with a modern flowing look.
class _TreeConnectorPainter extends CustomPainter {
  final List<_Edge> edges;

  _TreeConnectorPainter({required this.edges});

  @override
  void paint(Canvas canvas, Size size) {
    for (final edge in edges) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(
          colors: [
            edge.color.withValues(alpha: 0.85),
            edge.color.withValues(alpha: 0.35),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(Rect.fromPoints(edge.start, edge.end));

      final path = Path()..moveTo(edge.start.dx, edge.start.dy);

      // Rounded-elbow connector: drop straight down from the parent, jog
      // sideways at the midpoint, then drop straight down into the child.
      // Always the same shape regardless of distance/angle, so every
      // branch in the chart reads consistently instead of alternating
      // between two different elbow orientations.
      const double cornerRadius = 14;

      final double midY = _lerpMid(edge.start.dy, edge.end.dy);
      final double dx = edge.end.dx - edge.start.dx;
      final double sign = dx == 0 ? 0 : (dx > 0 ? 1 : -1);
      final double r = math.min(
        cornerRadius,
        math.min((midY - edge.start.dy).abs(), dx.abs() / 2),
      );

      if (sign == 0 || r <= 0) {
        // Same x: a plain straight vertical line.
        path.lineTo(edge.end.dx, edge.end.dy);
      } else {
        path
          ..lineTo(edge.start.dx, midY - r)
          ..quadraticBezierTo(
              edge.start.dx, midY, edge.start.dx + sign * r, midY)
          ..lineTo(edge.end.dx - sign * r, midY)
          ..quadraticBezierTo(edge.end.dx, midY, edge.end.dx, midY + r)
          ..lineTo(edge.end.dx, edge.end.dy);
      }

      canvas.drawPath(path, paint);

      // Small dot where the connector meets the child node — subtle
      // "plug-in" visual cue.
      final dotPaint = Paint()..color = edge.color.withValues(alpha: 0.9);
      canvas.drawCircle(edge.end, 3, dotPaint);
    }
  }

  double _lerpMid(double a, double b) => a + (b - a) / 2;

  @override
  bool shouldRepaint(covariant _TreeConnectorPainter oldDelegate) {
    return oldDelegate.edges != edges;
  }
}
