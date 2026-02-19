import 'package:equatable/equatable.dart';
import '../domain/models/layout_block.dart';
import '../domain/models/bus_layout.dart';

abstract class LayoutEditorEvent extends Equatable {
  const LayoutEditorEvent();

  @override
  List<Object?> get props => [];
}

class LoadLayout extends LayoutEditorEvent {
  final BusLayout? layout;
  const LoadLayout({this.layout});
  
  @override
  List<Object?> get props => [layout];
}

class SwitchDeck extends LayoutEditorEvent {
  final int deckId;
  const SwitchDeck(this.deckId);

  @override
  List<Object?> get props => [deckId];
}

class SelectBlock extends LayoutEditorEvent {
  final String? blockId;
  const SelectBlock(this.blockId);

  @override
  List<Object?> get props => [blockId];
}

class AddBlock extends LayoutEditorEvent {
  final LayoutBlock block;
  const AddBlock(this.block);

  @override
  List<Object?> get props => [block];
}

class UpdateBlockPosition extends LayoutEditorEvent {
  final String blockId;
  final int newX;
  final int newY;
  const UpdateBlockPosition({
    required this.blockId,
    required this.newX,
    required this.newY,
  });

  @override
  List<Object?> get props => [blockId, newX, newY];
}

class RotateBlock extends LayoutEditorEvent {
  final String blockId;
  const RotateBlock(this.blockId);

  @override
  List<Object?> get props => [blockId];
}

class RemoveBlock extends LayoutEditorEvent {
  final String blockId;
  const RemoveBlock(this.blockId);

  @override
  List<Object?> get props => [blockId];
}

class RenumberSeats extends LayoutEditorEvent {
    const RenumberSeats();
}

class SaveLayout extends LayoutEditorEvent {
  const SaveLayout();
}
