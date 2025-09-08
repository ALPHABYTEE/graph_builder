// lib/widgets/tree_canvas.dart
import 'package:flutter/material.dart';
import '../controllers/tree_controller.dart';
import '../layout/tree_layout.dart';
import '../models/tree_node.dart';
import 'node_widget.dart';

class TreeCanvas extends StatelessWidget {
  const TreeCanvas({
    super.key,
    required this.controller,
  });

  final TreeController controller;

  @override
  Widget build(BuildContext context) {
    final TreeLayoutResult result = TreeLayout().layout(controller.root);
    final Map<TreeNode, Offset> positions = result.positions;

    return SizedBox(
      width: result.size.width,
      height: result.size.height,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          // Edges
          Positioned.fill(
            child: CustomPaint(
              painter: _EdgesPainter(
                positions: positions,
                root: controller.root,
                color: Theme.of(context).colorScheme.outline.withOpacity(0.7),
              ),
            ),
          ),
          // Nodes
          ...positions.entries.map((entry) {
            final node = entry.key;
            final Offset p = entry.value;
            return Positioned(
              left: p.dx - 22,
              top: p.dy - 22,
              child: NodeWidget(
                node: node,
                isActive: identical(node, controller.activeNode),
                onTap: () => controller.selectNode(node),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _EdgesPainter extends CustomPainter {
  _EdgesPainter({
    required this.positions,
    required this.root,
    required this.color,
  });

  final Map<TreeNode, Offset> positions;
  final TreeNode root;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (final node in root.traversePreOrder()) {
      final Offset? parentCenter = positions[node];
      if (parentCenter == null) continue;
      for (final child in node.children) {
        final Offset? childCenter = positions[child];
        if (childCenter == null) continue;

        // Gentle curved connection
        final Path path = Path()
          ..moveTo(parentCenter.dx, parentCenter.dy + 22)
          ..cubicTo(
            parentCenter.dx,
            parentCenter.dy + 48,
            childCenter.dx,
            childCenter.dy - 48,
            childCenter.dx,
            childCenter.dy - 22,
          );
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _EdgesPainter oldDelegate) {
    return oldDelegate.positions != positions || oldDelegate.color != color;
    }
}