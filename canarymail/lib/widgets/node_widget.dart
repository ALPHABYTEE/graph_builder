// lib/widgets/node_widget.dart
import 'package:flutter/material.dart';
import '../models/tree_node.dart';

class NodeWidget extends StatelessWidget {
  const NodeWidget({
    super.key,
    required this.node,
    required this.isActive,
    required this.onTap,
    this.radius = 22,
  });

  final TreeNode node;
  final bool isActive;
  final VoidCallback onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color base = isActive ? scheme.primary : scheme.secondaryContainer;
    final Color text = isActive ? scheme.onPrimary : scheme.onSecondaryContainer;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        scale: isActive ? 1.12 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          width: radius * 2,
          height: radius * 2,
          decoration: BoxDecoration(
            color: base,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: base.withOpacity(0.25),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
            gradient: isActive
                ? LinearGradient(
                    colors: [base, base.withOpacity(0.85)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            '${node.id}',
            style: TextStyle(
              color: text,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}