import 'package:flutter/material.dart';
import '../../domain/models/layout_block.dart';

class BlockWidget extends StatelessWidget {
  final LayoutBlock block;
  final double cellSize;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool isPreview;

  const BlockWidget({
    super.key,
    required this.block,
    this.cellSize = 40.0,
    this.onTap,
    this.isSelected = false,
    this.isPreview = false,
  });

  @override
  Widget build(BuildContext context) {
    // Rotation handling
    // We can swap width/height visually if we want, but the model already swapped them if rotated 90/270?
    // Wait, the model rotation logic: "Swap dimensions". 
    // So if it's rotated, width is already the height.
    // But we might want to rotate the *content* (like an icon).
    
    // For now, assume model W/H are the bounding box in the grid.
    final width = block.width * cellSize;
    final height = block.height * cellSize;

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(2.0),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _getColor(block.type).withOpacity(isPreview ? 0.6 : 1.0),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: isSelected ? Colors.blueAccent : Colors.black12,
              width: isSelected ? 2.0 : 1.0,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    )
                  ]
                : null,
          ),
          child: Stack(
            children: [
               Center(
                  child: RotatedBox(
                    quarterTurns: (block.rotation / 90).round(),
                    child: _getIcon(block.type),
                  ),
               ),
               if (block.seatNumber != null)
                 Positioned(
                   top: 2,
                   right: 2,
                   child: Text(
                     block.seatNumber!,
                     style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                   ),
                 ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColor(BlockType type) {
    switch (type) {
      case BlockType.seater: return Colors.green.shade100;
      case BlockType.sleeper: return Colors.purple.shade100;
      case BlockType.semiSleeper: return Colors.teal.shade100;
      case BlockType.driver: return Colors.grey.shade400;
      case BlockType.door: return Colors.brown.shade200;
      case BlockType.stairs: return Colors.orange.shade200;
      case BlockType.toilet: return Colors.lightBlue.shade100;
      case BlockType.spacer: return Colors.transparent;
    }
  }

  Widget _getIcon(BlockType type) {
    switch (type) {
      case BlockType.seater: return const Icon(Icons.event_seat, size: 16);
      case BlockType.sleeper: return const Icon(Icons.hotel, size: 16);
      case BlockType.semiSleeper: return const Icon(Icons.chair, size: 16);
      case BlockType.driver: return const Icon(Icons.drive_eta, size: 16);
      case BlockType.door: return const Icon(Icons.sensor_door, size: 16);
      case BlockType.stairs: return const Icon(Icons.stairs, size: 16);
      case BlockType.toilet: return const Icon(Icons.wc, size: 16);
      case BlockType.spacer: return const SizedBox();
    }
  }
}
