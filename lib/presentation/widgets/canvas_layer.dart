import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/layout_editor_bloc.dart';
import '../../application/layout_editor_event.dart';
import '../../domain/models/layout_block.dart';
import 'block_widget.dart';
import 'grid_painter.dart';

class CanvasLayer extends StatelessWidget {
  final int deckId; // Added deckId
  final int rows;
  final int cols;
  final List<LayoutBlock> items;
  final double cellSize;

  const CanvasLayer({
    super.key,
    required this.deckId, // Required
    required this.rows,
    required this.cols,
    required this.items,
    this.cellSize = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DragTarget<LayoutBlock>(
          onAcceptWithDetails: (details) {
            final renderBox = context.findRenderObject() as RenderBox;
            final localPos = renderBox.globalToLocal(details.offset);
            
            // Snap to grid
            final x = (localPos.dx / cellSize).floor();
            final y = (localPos.dy / cellSize).floor();
            
            final droppedBlock = details.data;
            
            // Check if it's a new block from toolbox (ID="NEW")
            if (droppedBlock.id == "NEW") {
                final newId = DateTime.now().millisecondsSinceEpoch.toString(); 
                final newBlock = droppedBlock.copyWith(
                    id: newId, 
                    x: x, 
                    y: y,
                    deck: deckId, // Use the current deckId
                );
                context.read<LayoutEditorBloc>().add(AddBlock(newBlock));
            } else {
                // Existing block being moved. 
                // If we want to support moving between decks, we need to update deck here too.
                // But UpdateBlockPosition event only has x, y. 
                // If we want cross-deck move, we need a new event or update UpdateBlockPosition.
                // For now, assuming drag within same deck layout (since we only render one deck).
                // If items contains it, it's on this deck.
                context.read<LayoutEditorBloc>().add(UpdateBlockPosition(
                    blockId: droppedBlock.id, 
                    newX: x, 
                    newY: y
                ));
            }
          },
          onWillAcceptWithDetails: (details) => true,
          builder: (context, candidateData, rejectedData) {
            return CustomPaint(
              painter: GridPainter(rows: rows, cols: cols, cellSize: cellSize),
              size: Size(cols * cellSize, rows * cellSize),
              child: SizedBox(
                width: cols * cellSize,
                height: rows * cellSize,
                child: Stack(
                  children: [
                    ...items.map((block) {
                      return Positioned(
                        left: block.x * cellSize,
                        top: block.y * cellSize,
                        child: Draggable<LayoutBlock>(
                          data: block,
                          feedback: Material(
                            color: Colors.transparent,
                            child: BlockWidget(block: block, cellSize: cellSize, isPreview: true),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.3, 
                            child: BlockWidget(block: block, cellSize: cellSize),
                          ),
                          onDragEnd: (details) {
                              if (details.wasAccepted) {
                                  // Remove old if moved? 
                                  // Wait, drag target adds new. We need to handle Move vs Add.
                                  // Strategy: The Draggable data has ID.
                                  // If ID exists in layout, it's a move.
                                  // If not (toolbox), it's add.
                                  // Actually, cleaner is: Canvas handles both.
                                  
                                  // Let's improve onAccept:
                                  // If block.id is found in existing items -> Move
                                  // Else -> Add
                                  
                                  // We can do this Logic in BLoC or here. 
                                  // The DragTarget strictly calls AddBlock in current impl.
                                  // Let's update `onAcceptWithDetails` logic below.
                              }
                          },
                          child: BlockWidget(
                            block: block,
                            cellSize: cellSize,
                            isSelected: context.select((LayoutEditorBloc bloc) => 
                                bloc.state.selectedBlockId == block.id),
                            onTap: () {
                              context.read<LayoutEditorBloc>().add(SelectBlock(block.id));
                            },
                          ),
                        ),
                      );
                    }).toList(),
                    
                    // Ghost for candidate?
                    if (candidateData.isNotEmpty)
                        ...candidateData.map((block) {
                             // We don't strictly know where it is hovering in this builder 
                             // without more complex state or LayoutBuilder/MouseRegion.
                             // DragTarget builder doesn't give pointer pos.
                             // So skipping ghost for now.
                             return const SizedBox();
                        }).toList(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
