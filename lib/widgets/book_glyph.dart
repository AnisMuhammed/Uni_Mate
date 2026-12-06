import 'package:flutter/material.dart';

/// Closed-book outline used for course tiles.
///
/// The bundled Material icon set only offers a book with a bookmark ribbon,
/// while the reference design uses a plain closed book: a rounded cover with a
/// spine on the start edge and a single page line near the bottom. Drawing it
/// directly keeps every course tile pixel-consistent with the reference.
class BookGlyph extends StatelessWidget {
  const BookGlyph({
    super.key,
    required this.color,
    this.size = 24,
    this.strokeWidth,
  });

  final Color color;
  final double size;
  final double? strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BookPainter(
          color: color,
          strokeWidth: strokeWidth ?? size * 0.05,
        ),
      ),
    );
  }
}

class _BookPainter extends CustomPainter {
  const _BookPainter({required this.color, required this.strokeWidth});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24;
    final w = strokeWidth / s;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Cover: square-ish start edge, generous rounding on the top-right and
    // bottom-left corners, small rounding elsewhere.
    final cover = Path()
      ..moveTo(4.1, 3.5)
      ..lineTo(14.6, 3.5)
      ..cubicTo(18.2, 3.5, 20.1, 5.7, 20.1, 9.3)
      ..lineTo(20.1, 19.2)
      ..cubicTo(20.1, 20.2, 19.5, 20.7, 18.5, 20.7)
      ..lineTo(7.3, 20.7)
      ..cubicTo(5.2, 20.7, 3.9, 19.2, 3.9, 17.1)
      ..lineTo(3.9, 4.7)
      ..cubicTo(3.9, 4.0, 4.0, 3.5, 4.1, 3.5);
    canvas.drawPath(cover, paint);

    // Page line joining the spine to the outer cover edge.
    final page = Path()
      ..moveTo(3.9 + w / 2, 17.1)
      ..lineTo(20.1 - w / 2, 17.1);
    canvas.drawPath(page, paint);
  }

  @override
  bool shouldRepaint(_BookPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}
