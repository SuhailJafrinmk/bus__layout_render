import '../models/bus_layout.dart';
import '../models/deck.dart';
import '../models/layout_block.dart';
import 'placement_validator.dart';

class LayoutEngine {
  final PlacementValidator _validator;

  LayoutEngine(this._validator);

  /// Adds a new block to the layout. Throws Exception if invalid.
  BusLayout addBlock(BusLayout currentLayout, LayoutBlock newBlock) {
    final deckIndex = currentLayout.decks.indexWhere((d) => d.deckId == newBlock.deck);
    if (deckIndex == -1) throw Exception("Deck not found");

    final deck = currentLayout.decks[deckIndex];
    final error = _validator.validate(newBlock, deck);
    
    if (error != null) throw Exception(error);

    final updatedDeck = deck.copyWith(
      items: [...deck.items, newBlock],
    );

    final updatedDecks = List<Deck>.from(currentLayout.decks);
    updatedDecks[deckIndex] = updatedDeck;

    return currentLayout.copyWith(decks: updatedDecks);
  }

  /// Removes a block by ID.
  BusLayout removeBlock(BusLayout currentLayout, String blockId) {
    final updatedDecks = currentLayout.decks.map((deck) {
      if (deck.items.any((b) => b.id == blockId)) {
        return deck.copyWith(
          items: deck.items.where((b) => b.id != blockId).toList(),
        );
      }
      return deck;
    }).toList();

    return currentLayout.copyWith(decks: updatedDecks);
  }

  /// Moves a block to a new position.
  BusLayout moveBlock(BusLayout currentLayout, String blockId, int newX, int newY) {
    // Find the block
    LayoutBlock? existingBlock;
    int deckIndex = -1;

    for (int i = 0; i < currentLayout.decks.length; i++) {
        final b = currentLayout.decks[i].items.where((b) => b.id == blockId).firstOrNull;
        if (b != null) {
            existingBlock = b;
            deckIndex = i;
            break;
        }
    }

    if (existingBlock == null || deckIndex == -1) throw Exception("Block not found");

    final movedBlock = existingBlock.copyWith(x: newX, y: newY);
    
    // Validate
    // Use a temp deck list without the old block for collision check
    final currentDeck = currentLayout.decks[deckIndex];
    final itemsWithoutOld = currentDeck.items.where((b) => b.id != blockId).toList();
    final tempDeck = currentDeck.copyWith(items: itemsWithoutOld);
    
    final error = _validator.validate(movedBlock, tempDeck);
    if (error != null) throw Exception(error);

    // Update
    final newItems = [...itemsWithoutOld, movedBlock];
    final newDeck = currentDeck.copyWith(items: newItems);
    
    final updatedDecks = List<Deck>.from(currentLayout.decks);
    updatedDecks[deckIndex] = newDeck;

    return currentLayout.copyWith(decks: updatedDecks);
  }

  /// Rotates a block 90 degrees clockwise.
  BusLayout rotateBlock(BusLayout currentLayout, String blockId) {
    // Find and rotate
     // Find the block
    LayoutBlock? existingBlock;
    int deckIndex = -1;

    for (int i = 0; i < currentLayout.decks.length; i++) {
        final b = currentLayout.decks[i].items.where((b) => b.id == blockId).firstOrNull;
        if (b != null) {
            existingBlock = b;
            deckIndex = i;
            break;
        }
    }

    if (existingBlock == null || deckIndex == -1) throw Exception("Block not found");

    // Rotate logic: Swap W and H. Update rotation.
    // 0 -> 90 -> 180 -> 270 -> 0
    final newRotation = (existingBlock.rotation + 90) % 360;
    // Swap dimensions
    final newW = existingBlock.height;
    final newH = existingBlock.width;

    final rotatedBlock = existingBlock.copyWith(
        width: newW,
        height: newH,
        rotation: newRotation,
    );

     // Validate
    final currentDeck = currentLayout.decks[deckIndex];
    final itemsWithoutOld = currentDeck.items.where((b) => b.id != blockId).toList();
    final tempDeck = currentDeck.copyWith(items: itemsWithoutOld);
    
    final error = _validator.validate(rotatedBlock, tempDeck);
    if (error != null) throw Exception(error);

    // Update
    final newItems = [...itemsWithoutOld, rotatedBlock];
    final newDeck = currentDeck.copyWith(items: newItems);
    
    final updatedDecks = List<Deck>.from(currentLayout.decks);
    updatedDecks[deckIndex] = newDeck;

    return currentLayout.copyWith(decks: updatedDecks);
  }
}
