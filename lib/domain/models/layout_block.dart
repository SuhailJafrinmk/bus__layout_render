import 'package:flutter/foundation.dart';

enum BlockType {
  seater,
  sleeper,
  semiSleeper,
  driver,
  door,
  stairs,
  toilet,
  spacer,
}

class LayoutBlock {
  final String id;
  final BlockType type;
  final int x;
  final int y;
  final int width;
  final int height;
  final int deck; // 0: Lower, 1: Upper
  final int rotation; // 0, 90, 180, 270
  final String? seatNumber;
  final Map<String, dynamic> metadata;

  const LayoutBlock({
    required this.id,
    required this.type,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.deck,
    this.rotation = 0,
    this.seatNumber,
    this.metadata = const {},
  });

  LayoutBlock copyWith({
    String? id,
    BlockType? type,
    int? x,
    int? y,
    int? width,
    int? height,
    int? deck,
    int? rotation,
    String? seatNumber,
    Map<String, dynamic>? metadata,
  }) {
    return LayoutBlock(
      id: id ?? this.id,
      type: type ?? this.type,
      x: x ?? this.x,
      y: y ?? this.y,
      width: width ?? this.width,
      height: height ?? this.height,
      deck: deck ?? this.deck,
      rotation: rotation ?? this.rotation,
      seatNumber: seatNumber ?? this.seatNumber,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString().split('.').last.toUpperCase(),
      'x': x,
      'y': y,
      'w': width,
      'h': height,
      'deck': deck,
      'rotation': rotation,
      if (seatNumber != null) 'seatNumber': seatNumber,
      'props': metadata,
    };
  }

  factory LayoutBlock.fromJson(Map<String, dynamic> json) {
    return LayoutBlock(
      id: json['id'],
      type: BlockType.values.firstWhere(
        (e) => e.toString().split('.').last.toUpperCase() == json['type'],
        orElse: () => BlockType.spacer,
      ),
      x: json['x'],
      y: json['y'],
      width: json['w'],
      height: json['h'],
      deck: json['deck'],
      rotation: json['rotation'] ?? 0,
      seatNumber: json['seatNumber'],
      metadata: json['props'] ?? {},
    );
  }
}
