import 'package:equatable/equatable.dart';
import '../domain/models/bus_layout.dart';

enum LayoutEditorStatus { initial, loading, loaded, error }

class LayoutEditorState extends Equatable {
  final LayoutEditorStatus status;
  final BusLayout? currentLayout;
  final int selectedDeckId;
  final String? selectedBlockId;
  final String? errorMessage;
  
  // Undo/Redo stacks can go here later

  const LayoutEditorState({
    this.status = LayoutEditorStatus.initial,
    this.currentLayout,
    this.selectedDeckId = 0,
    this.selectedBlockId,
    this.errorMessage,
  });

  LayoutEditorState copyWith({
    LayoutEditorStatus? status,
    BusLayout? currentLayout,
    int? selectedDeckId,
    String? selectedBlockId,
    String? errorMessage,
  }) {
    return LayoutEditorState(
      status: status ?? this.status,
      currentLayout: currentLayout ?? this.currentLayout,
      selectedDeckId: selectedDeckId ?? this.selectedDeckId,
      // If we pass null, we want to clear selection. 
      // But copyWith usually ignores null. We need a way to clear. 
      // For simplicity, let's treat explicit empty string as clear or manage carefully.
      // Actually standard pattern: 
      selectedBlockId: selectedBlockId, 
      errorMessage: errorMessage,
    );
  }
  
  // Overload to allow clearing selection
  LayoutEditorState copyWithClearSelection({
      LayoutEditorStatus? status,
      BusLayout? currentLayout,
      int? selectedDeckId,
      String? errorMessage,
  }) {
      return LayoutEditorState(
          status: status ?? this.status,
          currentLayout: currentLayout ?? this.currentLayout,
          selectedDeckId: selectedDeckId ?? this.selectedDeckId,
          selectedBlockId: null,
          errorMessage: errorMessage,
      );
  }

  @override
  List<Object?> get props => [
    status, 
    currentLayout, 
    selectedDeckId, 
    selectedBlockId, 
    errorMessage
  ];
}
