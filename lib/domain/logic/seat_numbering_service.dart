import '../models/bus_layout.dart';
import '../models/deck.dart';
import '../models/layout_block.dart';

class SeatNumberingService {
  /// Renumbers all seats in the layout.
  /// [sortLeftToRight]: if true, sorts by row then col (L-R). If false, col then row (Front-Back).
  /// [lowerDeckPrefix]: Prefix for lower deck seats (e.g. 'L').
  /// [upperDeckPrefix]: Prefix for upper deck seats (e.g. 'U').
  BusLayout renumberSeats(
    BusLayout layout, {
    bool sortLeftToRight = true,
    String lowerDeckPrefix = 'L',
    String upperDeckPrefix = 'U',
  }) {
    List<Deck> newDecks = [];

    for (var deck in layout.decks) {
      // 1. Filter seats
      List<LayoutBlock> otherBlocks = [];
      List<LayoutBlock> seats = [];

      for (var block in deck.items) {
        if (_isSeat(block.type)) {
          seats.add(block);
        } else {
          otherBlocks.add(block);
        }
      }

      // 2. Sort seats
      seats.sort((a, b) {
        if (sortLeftToRight) {
          // Row (y) primary, Col (x) secondary
          int cmp = a.y.compareTo(b.y);
          if (cmp != 0) return cmp;
          return a.x.compareTo(b.x);
        } else {
          // Col (x) primary, Row (y) secondary
          int cmp = a.x.compareTo(b.x);
          if (cmp != 0) return cmp;
          return a.y.compareTo(b.y);
        }
      });

      // 3. Assign Numbers
      List<LayoutBlock> renumberedSeats = [];
      String prefix = deck.deckId == 0 ? lowerDeckPrefix : upperDeckPrefix;
      
      for (int i = 0; i < seats.length; i++) {
        renumberedSeats.add(seats[i].copyWith(
          seatNumber: "$prefix${i + 1}",
        ));
      }

      // 4. Reconstruct Deck
      newDecks.add(deck.copyWith(
        items: [...otherBlocks, ...renumberedSeats],
      ));
    }

    return layout.copyWith(decks: newDecks);
  }

  bool _isSeat(BlockType type) {
    return type == BlockType.seater || 
           type == BlockType.sleeper || 
           type == BlockType.semiSleeper;
  }
}
