// lib/layout/tree_layout.dart
import 'dart:ui';
import 'dart:math' as math;

import '../models/tree_node.dart';

class TreeLayoutResult {
  const TreeLayoutResult({
    required this.positions,
    required this.size,
    required this.maxDepth,
  });

  final Map<TreeNode, Offset> positions;
  final Size size;
  final int maxDepth;
}

class TreeLayout {
  TreeLayout({
    this.horizontalSpacing = 96,
    this.verticalSpacing = 100,
    this.margin = 64,
  });

  final double horizontalSpacing;
  final double verticalSpacing;
  final double margin;

  TreeLayoutResult layout(TreeNode root) {
    final Map<TreeNode, double> widths = <TreeNode, double>{};
    final double totalUnits = _computeWidths(root, widths);
    final Map<TreeNode, Offset> positions = <TreeNode, Offset>{};
    _assignPositions(root, 0, 0, widths, positions);

    final int maxDepth = _computeMaxDepth(root, 0);
    final Size size = Size(
      margin * 2 + totalUnits * horizontalSpacing,
      margin * 2 + (maxDepth + 1) * verticalSpacing,
    );
    return TreeLayoutResult(positions: positions, size: size, maxDepth: maxDepth);
  }

  double _computeWidths(TreeNode node, Map<TreeNode, double> out) {
    if (node.isLeaf) {
      out[node] = 1;
      return 1;
    }
    double sum = 0;
    for (final child in node.children) {
      sum += _computeWidths(child, out);
    }
    // Ensure a minimum width so a parent is centered nicely over narrow subtrees.
    out[node] = math.max(1, sum);
    return out[node]!;
  }

  void _assignPositions(
    TreeNode node,
    double startUnitX,
    int depth,
    Map<TreeNode, double> widths,
    Map<TreeNode, Offset> positions,
  ) {
    final double myWidth = widths[node]!;
    final double centerUnitX = startUnitX + myWidth / 2;
    final double x = margin + centerUnitX * horizontalSpacing;
    final double y = margin + depth * verticalSpacing;
    positions[node] = Offset(x, y);

    double childStart = startUnitX;
    for (final child in node.children) {
      _assignPositions(child, childStart, depth + 1, widths, positions);
      childStart += widths[child]!;
    }
  }

  int _computeMaxDepth(TreeNode node, int current) {
    if (node.isLeaf) return current;
    int maxDepth = current;
    for (final child in node.children) {
      maxDepth = math.max(maxDepth, _computeMaxDepth(child, current + 1));
    }
    return maxDepth;
  }
}