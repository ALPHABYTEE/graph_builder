// lib/ui/home_page.dart
import 'package:flutter/material.dart';
import '../controllers/tree_controller.dart';
import '../widgets/tree_canvas.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TreeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TreeController();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleAddChild() {
    final ok = _controller.addChildToActive();
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maximum depth of 100 reached.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _handleDelete() {
    _controller.deleteActiveNode();
  }

  void _handleReset() {
    _controller.reset();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reset to root node.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final active = _controller.activeNode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Graph Builder'),
        actions: [
          IconButton(
            tooltip: 'Reset',
            onPressed: _handleReset,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Material(
            color: theme.colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.circle, size: 14, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    'Active node: ${active.id}  •  Depth: ${active.depth}  •  Total: ${_controller.nodeCount}',
                    style: theme.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  const Text('Tip: Tap to select, + to add, 🗑 to delete'),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: theme.colorScheme.surface,
              alignment: Alignment.center,
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 2.5,
                boundaryMargin: const EdgeInsets.all(400),
                child: TreeCanvas(controller: _controller),
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingActionButton.extended(
              heroTag: 'add',
              onPressed: _handleAddChild,
              icon: const Icon(Icons.add),
              label: const Text('Add child'),
            ),
            const SizedBox(height: 12),
            FloatingActionButton.extended(
              heroTag: 'delete',
              onPressed: _handleDelete,
              backgroundColor: theme.colorScheme.errorContainer,
              foregroundColor: theme.colorScheme.onErrorContainer,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete'),
            ),
          ],
        ),
      ),
    );
  }
}