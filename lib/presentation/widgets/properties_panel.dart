import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/layout_editor_bloc.dart';
import '../../application/layout_editor_event.dart';
import '../../application/layout_editor_state.dart';
import '../../domain/models/layout_block.dart';

class PropertiesPanel extends StatelessWidget {
  const PropertiesPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutEditorBloc, LayoutEditorState>(
      builder: (context, state) {
        if (state.selectedBlockId == null) {
          return Container(
            width: 250,
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade100,
            child: const Center(child: Text("Select an item to edit properties")),
          );
        }

        final selectedBlock = state.currentLayout?.decks
            .expand((d) => d.items)
            .firstWhere((b) => b.id == state.selectedBlockId, orElse: () => _emptyBlock());
        
        if (selectedBlock?.id == "empty") return const SizedBox();

        return Container(
          width: 250,
          padding: const EdgeInsets.all(16),
          color: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Properties", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Text("Type: ${selectedBlock!.type.name.toUpperCase()}"),
              const SizedBox(height: 8),
              Text("Position: (${selectedBlock.x}, ${selectedBlock.y})"),
              const SizedBox(height: 8),
              Text("Dimensions: ${selectedBlock.width} x ${selectedBlock.height}"),
              const SizedBox(height: 16),
              
              if (selectedBlock.seatNumber != null)
                  TextFormField(
                      initialValue: selectedBlock.seatNumber,
                      decoration: const InputDecoration(labelText: "Seat Number"),
                      onChanged: (val) {
                          // Update block metadata logic can be added here
                          // For now, seat number is usually auto-generated
                      },
                  ),
              
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.rotate_right),
                    onPressed: () {
                      context.read<LayoutEditorBloc>().add(RotateBlock(selectedBlock.id));
                    },
                    tooltip: "Rotate",
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      context.read<LayoutEditorBloc>().add(RemoveBlock(selectedBlock.id));
                    },
                    tooltip: "Delete",
                  ),
                ],
              ),
              const Spacer(),
              if (state.errorMessage != null)
                  Text(
                      state.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                  ),
            ],
          ),
        );
      },
    );
  }

  LayoutBlock _emptyBlock() {
      // Return a dummy block or handle null gracefully
      return const LayoutBlock(id: "empty", type: BlockType.spacer, x: 0, y: 0, width: 0, height: 0, deck: 0);
  }
}
