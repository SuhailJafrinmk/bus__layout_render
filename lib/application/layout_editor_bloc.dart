import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/logic/layout_engine.dart';
import '../domain/logic/seat_numbering_service.dart';
import '../domain/models/bus_layout.dart';
import '../domain/models/deck.dart';
import 'layout_editor_event.dart';
import 'layout_editor_state.dart';

class LayoutEditorBloc extends Bloc<LayoutEditorEvent, LayoutEditorState> {
  final LayoutEngine _layoutEngine;
  final SeatNumberingService _seatNumberingService;

  LayoutEditorBloc({
    required LayoutEngine layoutEngine,
    required SeatNumberingService seatNumberingService,
  })  : _layoutEngine = layoutEngine,
        _seatNumberingService = seatNumberingService,
        super(const LayoutEditorState()) {
    on<LoadLayout>(_onLoadLayout);
    on<SwitchDeck>(_onSwitchDeck);
    on<SelectBlock>(_onSelectBlock);
    on<AddBlock>(_onAddBlock);
    on<UpdateBlockPosition>(_onUpdateBlockPosition);
    on<RotateBlock>(_onRotateBlock);
    on<RemoveBlock>(_onRemoveBlock);
    on<RenumberSeats>(_onRenumberSeats);
  }

  void _onLoadLayout(LoadLayout event, Emitter<LayoutEditorState> emit) {
    if (event.layout != null) {
      emit(state.copyWith(
        status: LayoutEditorStatus.loaded,
        currentLayout: event.layout,
        selectedDeckId: 0,
      ));
    } else {
        // Create default layout
        final defaultLayout = BusLayout(
            busLayoutId: "new-layout",
            busModel: "New Bus",
            decks: [
                Deck(deckId: 0, name: "Lower Deck", rows: 15, cols: 5),
                Deck(deckId: 1, name: "Upper Deck", rows: 15, cols: 5),
            ]
        );
        emit(state.copyWith(
            status: LayoutEditorStatus.loaded,
            currentLayout: defaultLayout,
            selectedDeckId: 0,
        ));
    }
  }

  void _onSwitchDeck(SwitchDeck event, Emitter<LayoutEditorState> emit) {
    emit(state.copyWithClearSelection(selectedDeckId: event.deckId));
  }

  void _onSelectBlock(SelectBlock event, Emitter<LayoutEditorState> emit) {
      emit(state.copyWith(selectedBlockId: event.blockId));
  }

  void _onAddBlock(AddBlock event, Emitter<LayoutEditorState> emit) {
    try {
      if (state.currentLayout == null) return;
      
      final newLayout = _layoutEngine.addBlock(state.currentLayout!, event.block);
      emit(state.copyWith(
        currentLayout: newLayout,
        errorMessage: null, // Clear error
      ));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  void _onUpdateBlockPosition(UpdateBlockPosition event, Emitter<LayoutEditorState> emit) {
    try {
       if (state.currentLayout == null) return;
       
       final newLayout = _layoutEngine.moveBlock(
           state.currentLayout!, 
           event.blockId, 
           event.newX, 
           event.newY
       );
       
       emit(state.copyWith(
           currentLayout: newLayout, 
           errorMessage: null
       ));
    } catch (e) {
        emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  void _onRotateBlock(RotateBlock event, Emitter<LayoutEditorState> emit) {
      try {
          if (state.currentLayout == null) return;
          final newLayout = _layoutEngine.rotateBlock(state.currentLayout!, event.blockId);
          emit(state.copyWith(currentLayout: newLayout, errorMessage: null));
      } catch (e) {
          emit(state.copyWith(errorMessage: e.toString()));
      }
  }

  void _onRemoveBlock(RemoveBlock event, Emitter<LayoutEditorState> emit) {
       if (state.currentLayout == null) return;
       final newLayout = _layoutEngine.removeBlock(state.currentLayout!, event.blockId);
       emit(state.copyWithClearSelection(currentLayout: newLayout));
  }
  
  void _onRenumberSeats(RenumberSeats event, Emitter<LayoutEditorState> emit) {
      if (state.currentLayout == null) return;
      final newLayout = _seatNumberingService.renumberSeats(state.currentLayout!);
      emit(state.copyWith(currentLayout: newLayout));
  }
}
