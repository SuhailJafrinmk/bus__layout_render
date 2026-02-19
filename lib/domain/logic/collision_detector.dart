import '../models/layout_block.dart';

class CollisionDetector {
  bool isColliding(LayoutBlock a, LayoutBlock b) {
    if (a.deck != b.deck) return false;
    
    // Check if rectangles overlap
    // a.left < b.right && a.right > b.left && a.top < b.bottom && a.bottom > b.top
    
    // a coordinates
    final int aLeft = a.x;
    final int aRight = a.x + a.width;
    final int aTop = a.y;
    final int aBottom = a.y + a.height;
    
    // b coordinates
    final int bLeft = b.x;
    final int bRight = b.x + b.width;
    final int bTop = b.y;
    final int bBottom = b.y + b.height;
    
    return aLeft < bRight && aRight > bLeft && aTop < bBottom && aBottom > bTop;
  }

  bool hasCollision(LayoutBlock newBlock, List<LayoutBlock> existingBlocks) {
    for (final block in existingBlocks) {
      if (block.id == newBlock.id) continue; // Skip self if checking existing update
      if (isColliding(newBlock, block)) {
        return true;
      }
    }
    return false;
  }
  
  List<LayoutBlock> getCollidingBlocks(LayoutBlock newBlock, List<LayoutBlock> existingBlocks) {
    return existingBlocks.where((block) {
       if (block.id == newBlock.id) return false;
       return isColliding(newBlock, block);
    }).toList();
  }
}
