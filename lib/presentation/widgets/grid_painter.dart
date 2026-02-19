import 'package:flutter/material.dart';

class GridPainter extends CustomPainter {
  final int rows;
  final int cols;
  final double cellSize;
  final Color gridColor;

  GridPainter({
    required this.rows,
    required this.cols,
    this.cellSize = 40.0,
    this.gridColor = Colors.grey,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor.withOpacity(0.3)
      ..strokeWidth = 1.0;

    // Draw vertical lines
    for (int i = 0; i <= cols; i++) {
        final x = i * cellSize;
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    
    // Draw horizontal lines
    for (int i = 0; i <= rows; i++) {
        final y = i * cellSize;
        canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) {
    return oldDelegate.rows != rows || 
           oldDelegate.cols != cols || 
           oldDelegate.cellSize != cellSize;
  }
}
