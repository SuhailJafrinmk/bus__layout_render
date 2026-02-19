import 'package:flutter_test/flutter_test.dart';
import 'package:bus_layout/domain/logic/collision_detector.dart';
import 'package:bus_layout/domain/logic/layout_engine.dart';
import 'package:bus_layout/domain/logic/placement_validator.dart';
import 'package:bus_layout/domain/models/bus_layout.dart';
import 'package:bus_layout/domain/models/deck.dart';
import 'package:bus_layout/domain/models/layout_block.dart';

void main() {
  group('LayoutEngine', () {
    late LayoutEngine engine;
    late BusLayout layout;

    setUp(() {
      final detector = CollisionDetector();
      final validator = PlacementValidator(detector);
      engine = LayoutEngine(validator);

      layout = const BusLayout(
        busLayoutId: 'test',
        busModel: 'test-model',
        decks: [
          Deck(deckId: 0, name: 'Lower', rows: 10, cols: 5, items: []),
        ],
      );
    });

    test('should add valid block', () {
      final block = const LayoutBlock(
        id: '1', type: BlockType.seater, x: 0, y: 0, width: 1, height: 1, deck: 0);
      
      final newLayout = engine.addBlock(layout, block);
      expect(newLayout.decks[0].items.length, 1);
      expect(newLayout.decks[0].items.first.id, '1');
    });

    test('should throw on out of bounds', () {
       final block = const LayoutBlock(
        id: '1', type: BlockType.seater, x: 5, y: 0, width: 1, height: 1, deck: 0);
       // x=5 is out of bounds for cols=5 (0-4) check? 
       // Logic: x + w <= cols. 5 + 1 = 6 > 5. valid indices 0..4?
       // If grid is 5 cols wide, valid x are usually 0,1,2,3,4.
       
       expect(() => engine.addBlock(layout, block), throwsException);
    });

    test('should throw on collision', () {
      final block1 = const LayoutBlock(
        id: '1', type: BlockType.seater, x: 0, y: 0, width: 1, height: 1, deck: 0);
      var newLayout = engine.addBlock(layout, block1);
      
      final block2 = const LayoutBlock(
        id: '2', type: BlockType.seater, x: 0, y: 0, width: 1, height: 1, deck: 0);
        
      expect(() => engine.addBlock(newLayout, block2), throwsException);
    });
  });
}
