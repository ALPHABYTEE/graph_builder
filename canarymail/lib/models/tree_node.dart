// lib/models/tree_node.dart
class TreeNode {
  TreeNode({required this.id, this.parent});

  final int id;
  TreeNode? parent;
  final List<TreeNode> children = <TreeNode>[];

  bool get isLeaf => children.isEmpty;

  int get depth {
    int d = 0;
    TreeNode? p = parent;
    while (p != null) {
      d++;
      p = p.parent;
    }
    return d;
  }

  void addChild(TreeNode child) {
    child.parent = this;
    children.add(child);
  }

  void removeChild(TreeNode child) {
    children.remove(child);
    child.parent = null;
  }

  Iterable<TreeNode> traversePreOrder() sync* {
    yield this;
    for (final child in children) {
      yield* child.traversePreOrder();
    }
  }
}