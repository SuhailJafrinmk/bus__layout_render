import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/layout_editor_bloc.dart';
import '../../application/layout_editor_event.dart';
import '../../application/layout_editor_state.dart';
import '../../domain/logic/collision_detector.dart';
import '../../domain/logic/layout_engine.dart';
import '../../domain/logic/placement_validator.dart';
import '../../domain/logic/seat_numbering_service.dart';
import '../widgets/canvas_layer.dart';
import '../widgets/properties_panel.dart';
import '../widgets/toolbox_panel.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency Injection Setup (Simple version for now)
    final collisionDetector = CollisionDetector();
    final validator = PlacementValidator(collisionDetector);
    final layoutEngine = LayoutEngine(validator);
    final seatService = SeatNumberingService();

    return BlocProvider(
      create: (context) => LayoutEditorBloc(
        layoutEngine: layoutEngine,
        seatNumberingService: seatService,
      )..add(const LoadLayout()),
      child: const EditorView(),
    );
  }
}

class EditorView extends StatelessWidget {
  const EditorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bus Layout Editor"),
        actions: [
          IconButton(
             icon: const Icon(Icons.format_list_numbered),
             tooltip: "Auto Renumber Seats",
             onPressed: () {
                 context.read<LayoutEditorBloc>().add(const RenumberSeats());
             },
          ),
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: "Export JSON",
            onPressed: () {
               final state = context.read<LayoutEditorBloc>().state;
               if (state.currentLayout != null) {
                   final jsonStr = const JsonEncoder.withIndent('  ').convert(state.currentLayout!.toJson());
                   print(jsonStr); // For debug
                   showDialog(context: context, builder: (context) => AlertDialog(
                       title: const Text("Layout JSON"),
                       content: SingleChildScrollView(child: SelectableText(jsonStr)),
                       actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))],
                   ));
               }
            },
          ),
        ],
      ),
      body: BlocBuilder<LayoutEditorBloc, LayoutEditorState>(
        builder: (context, state) {
            if (state.status == LayoutEditorStatus.initial || state.currentLayout == null) {
                return const Center(child: CircularProgressIndicator());
            }
            
            final currentDeck = state.currentLayout!.decks.firstWhere((d) => d.deckId == state.selectedDeckId);
            
            return Column(
                children: [
                    // Deck Switcher
                    Container(
                        color: Colors.grey.shade300,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                            children: [
                                const Text("Active Deck: "),
                                const SizedBox(width: 8),
                                ...state.currentLayout!.decks.map((deck) {
                                    final isActive = deck.deckId == state.selectedDeckId;
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 8.0),
                                      child: ChoiceChip(
                                          label: Text(deck.name),
                                          selected: isActive,
                                          onSelected: (selected) {
                                              if (selected) {
                                                  context.read<LayoutEditorBloc>().add(SwitchDeck(deck.deckId));
                                              }
                                          },
                                      ),
                                    );
                                }),
                            ],
                        ),
                    ),
                    Expanded(
                        child: Row(
                            children: [
                                const ToolboxPanel(),
                                Expanded(
                                    child: Container(
                                        color: Colors.white,
                                        child: Center(
                                            child: CanvasLayer(
                                                deckId: currentDeck.deckId, // Pass deckId
                                                rows: currentDeck.rows,
                                                cols: currentDeck.cols,
                                                items: currentDeck.items,
                                            ),
                                        ),
                                    ),
                                ),
                                const PropertiesPanel(),
                            ],
                        ),
                    ),
                ],
            );
        },
      ),
    );
  }
}
