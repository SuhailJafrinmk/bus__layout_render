import 'package:flutter_test/flutter_test.dart';
import 'package:bus_layout/domain/logic/collision_detector.dart';
import 'package:bus_layout/domain/models/layout_block.dart';

void main() {
  group('CollisionDetector', () {
    final detector = CollisionDetector();

    test('should detect overlap', () {
      final block1 = const LayoutBlock(
        id: '1', type: BlockType.seater, x: 0, y: 0, width: 2, height: 2, deck: 0);
      final block2 = const LayoutBlock(
        id: '2', type: BlockType.seater, x: 1, y: 1, width: 2, height: 2, deck: 0);
        
      expect(detector.isColliding(block1, block2), isTrue);
    });

    test('should not detect adjacent blocks', () {
      final block1 = const LayoutBlock(
        id: '1', type: BlockType.seater, x: 0, y: 0, width: 1, height: 1, deck: 0);
      final block2 = const LayoutBlock(
        id: '2', type: BlockType.seater, x: 1, y: 0, width: 1, height: 1, deck: 0);
        
      expect(detector.isColliding(block1, block2), isFalse);
    });
    
    test('should not detect blocks on different decks', () {
      final block1 = const LayoutBlock(
        id: '1', type: BlockType.seater, x: 0, y: 0, width: 2, height: 2, deck: 0);
      final block2 = const LayoutBlock(
        id: '2', type: BlockType.seater, x: 0, y: 0, width: 2, height: 2, deck: 1);
        
      expect(detector.isColliding(block1, block2), isFalse);
    });
  });
}
