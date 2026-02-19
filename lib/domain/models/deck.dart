import 'layout_block.dart';

class Deck {
  final int deckId;
  final String name;
  final int rows;
  final int cols;
  final List<LayoutBlock> items;

  const Deck({
    required this.deckId,
    required this.name,
    required this.rows,
    required this.cols,
    this.items = const [],
  });

  Deck copyWith({
    int? deckId,
    String? name,
    int? rows,
    int? cols,
    List<LayoutBlock>? items,
  }) {
    return Deck(
      deckId: deckId ?? this.deckId,
      name: name ?? this.name,
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,
      items: items ?? this.items,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deckId': deckId,
      'name': name,
      'dimensions': {'rows': rows, 'cols': cols},
      'items': items.map((e) => e.toJson()).toList(),
    };
  }

  factory Deck.fromJson(Map<String, dynamic> json) {
    return Deck(
      deckId: json['deckId'],
      name: json['name'],
      rows: json['dimensions']['rows'],
      cols: json['dimensions']['cols'],
      items: (json['items'] as List)
          .map((e) => LayoutBlock.fromJson(e))
          .toList(),
    );
  }
}
