import '../models/layout_block.dart';
import '../models/deck.dart';
import 'collision_detector.dart';

class PlacementValidator {
  final CollisionDetector _collisionDetector;

  PlacementValidator(this._collisionDetector);

  /// Validates if a block can be placed at the given position.
  /// Returns null if valid, or an error message string if invalid.
  String? validate(LayoutBlock block, Deck deck) {
    // 1. Check Deck ID match
    if (block.deck != deck.deckId) {
      return "Block belongs to deck ${block.deck} but placed on deck ${deck.deckId}";
    }

    // 2. Check Boundaries
    if (block.x < 0 || block.y < 0) {
      return "Block is out of bounds (negative coordinates)";
    }
    
    if (block.x + block.width > deck.cols) {
      return "Block extends beyond deck width";
    }
    
    if (block.y + block.height > deck.rows) {
      return "Block extends beyond deck height";
    }

    // 3. Check Collisions
    if (_collisionDetector.hasCollision(block, deck.items)) {
      return "Block collides with an existing item";
    }

    return null; // Valid
  }
}
