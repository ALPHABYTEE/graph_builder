// lib/controllers/tree_controller.dart
import 'package:flutter/foundation.dart';
import '../models/tree_node.dart';

class TreeController extends ChangeNotifier {
  TreeController() {
    _resetInternal();
  }

  static const int maxDepth = 100;

  late TreeNode _root;
  late TreeNode _activeNode;
  int _nextId = 2;

  TreeNode get root => _root;
  TreeNode get activeNode => _activeNode;
  int get nextId => _nextId;

  void reset() {
    _resetInternal();
    notifyListeners();
  }

  void _resetInternal() {
    _root = TreeNode(id: 1);
    _activeNode = _root;
    _nextId = 2;
  }

  void selectNode(TreeNode node) {
    _activeNode = node;
    notifyListeners();
  }

  bool addChildToActive() {
    if (_activeNode.depth + 1 >= maxDepth) {
      return false;
    }
    final child = TreeNode(id: _nextId++);
    _activeNode.addChild(child);
    _activeNode = child;
    notifyListeners();
    return true;
  }

  void deleteActiveNode() {
    // Never remove the root itself; deleting root clears its subtree.
    if (identical(_activeNode, _root)) {
      _root.children.clear();
      notifyListeners();
      return;
    }
    final parent = _activeNode.parent;
    if (parent == null) return;

    parent.removeChild(_activeNode);
    _activeNode = parent;
    notifyListeners();
  }

  int get nodeCount => _root.traversePreOrder().length;

  int get maxObservedDepth {
    int maxDepthSeen = 0;
    for (final node in _root.traversePreOrder()) {
      if (node.depth > maxDepthSeen) {
        maxDepthSeen = node.depth;
      }
    }
    return maxDepthSeen;
  }
}