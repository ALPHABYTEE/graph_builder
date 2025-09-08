# README.md

# Graph Builder (Flutter)
An elegant interactive app to create and navigate a tree-like graph of nodes.

## Features
- Starts with a single root node labeled "1".
- Tap any node to activate it (highlighted).
- Add child nodes to the active node; labels increment globally ("2", "3", ...).
- Delete the active node. Deleting a parent removes its entire subtree.
- Clear visual hierarchy with neat curved connectors.
- Smooth animations, shadows, and zoom/pan via `InteractiveViewer`.
- Maximum depth enforced at 100.

## Run
1. Install Flutter (stable channel).
2. In this project directory:
   ```bash
   flutter pub get
   flutter run