import 'package:flutter/material.dart';
import 'package:graphite/graphite.dart';
import 'package:elios_app/core/widgets/spider_view/energy_model.dart';
class SpiderView extends StatelessWidget {
  final EnergyNode root;

  const SpiderView({
    super.key,
    required this.root,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InteractiveViewer(
        constrained: false,
        child: DirectGraph(
          list: _buildGraphiteNodes(root),
          centered: true,
          defaultCellSize: const Size(100.0, 100.0),
          cellPadding: const EdgeInsets.all(20),
          orientation: MatrixOrientation.Horizontal,
          nodeBuilder: (context, node) {
            final energyNode = _findNode(root, node.id)!;
            return _buildEnergyNodeWidget(energyNode);
          },
        ),
      ),
    );
  }

  List<NodeInput> _buildGraphiteNodes(EnergyNode node) {
    List<NodeInput> result = [];

    void dfs(EnergyNode current) {
      final edges = current.children
          .map((child) => EdgeInput(type: EdgeArrowType.one, outcome: child.id))
          .toList();

      result.add(NodeInput(id: current.id, next: edges));
      for (var child in current.children) {
        dfs(child);
      }
    }

    dfs(node);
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

  Widget _buildEnergyNodeWidget(EnergyNode node) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: node.color,
          width: node.isActive ? 3 : 2,
        ),
        boxShadow: [
          BoxShadow(
            color: node.color.withValues(alpha: node.isActive ? 0.3 : 0.1),
            blurRadius: node.isActive ? 15 : 8,
            spreadRadius: node.isActive ? 3 : 1,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(node.icon, color: node.color, size: 24),
          const SizedBox(height: 4),
          Text(
            '${node.value.toStringAsFixed(node.value < 10 ? 1 : 0)} ${node.unit}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          if (node.percentage != null) ...[
            const SizedBox(height: 2),
            Text(
              node.percentage!,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              node.label,
              style: TextStyle(
                fontSize: 9,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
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
