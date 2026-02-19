import 'deck.dart';

class BusLayout {
  final String busLayoutId;
  final String busModel;
  final List<Deck> decks;

  const BusLayout({
    required this.busLayoutId,
    required this.busModel,
    this.decks = const [],
  });

  BusLayout copyWith({
    String? busLayoutId,
    String? busModel,
    List<Deck>? decks,
  }) {
    return BusLayout(
      busLayoutId: busLayoutId ?? this.busLayoutId,
      busModel: busModel ?? this.busModel,
      decks: decks ?? this.decks,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'busLayoutId': busLayoutId,
      'busModel': busModel,
      'decks': decks.map((e) => e.toJson()).toList(),
    };
  }

  factory BusLayout.fromJson(Map<String, dynamic> json) {
    return BusLayout(
      busLayoutId: json['busLayoutId'],
      busModel: json['busModel'],
      decks: (json['decks'] as List)
          .map((e) => Deck.fromJson(e))
          .toList(),
    );
  }
}
