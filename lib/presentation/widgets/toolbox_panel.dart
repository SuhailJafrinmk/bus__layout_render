import 'package:flutter/material.dart';
import '../../domain/models/layout_block.dart';
import 'block_widget.dart';

class ToolboxPanel extends StatelessWidget {
  const ToolboxPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      color: Colors.grey.shade200,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Toolbox", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                _buildDraggableItem(BlockType.seater, 1, 1, "Seater"),
                _buildDraggableItem(BlockType.sleeper, 1, 2, "Sleeper (V)"),
                _buildDraggableItem(BlockType.sleeper, 2, 1, "Sleeper (H)"),
                _buildDraggableItem(BlockType.semiSleeper, 1, 1, "Semi-Sleeper"),
                const Divider(),
                _buildDraggableItem(BlockType.driver, 1, 1, "Driver"),
                _buildDraggableItem(BlockType.door, 1, 1, "Door"),
                _buildDraggableItem(BlockType.stairs, 1, 2, "Stairs"),
                _buildDraggableItem(BlockType.toilet, 1, 1, "Toilet"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableItem(BlockType type, int w, int h, String label) {
    // We use "NEW" as ID to signal this is a fresh block
    final templateBlock = LayoutBlock(
      id: "NEW", 
      type: type,
      x: 0,
      y: 0,
      width: w,
      height: h,
      deck: 0, // Default, will change on drop
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Draggable<LayoutBlock>(
            data: templateBlock,
            feedback: Material(
              color: Colors.transparent,
              child: BlockWidget(block: templateBlock, cellSize: 30),
            ),
            child: BlockWidget(block: templateBlock, cellSize: 30),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
