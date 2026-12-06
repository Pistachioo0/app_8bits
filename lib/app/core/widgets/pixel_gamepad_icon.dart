import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PixelGamepadIcon extends StatelessWidget {
  const PixelGamepadIcon({
    super.key,
    required this.height,
    this.color = AppTheme.primaryNeon,
    this.detailColor = AppTheme.cardDark,
  });

  final double height;
  final Color color;
  final Color detailColor;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(height * 1.5, height),
      painter: _PixelGamepadPainter(color, detailColor),
    );
  }
}

class _PixelGamepadPainter extends CustomPainter {
  const _PixelGamepadPainter(this.color, this.detailColor);

  final Color color;
  final Color detailColor;

  static const _shape = [
    '.....########.....',
    '....##########....',
    '...############...',
    '..##############..',
    '.################.',
    '##################',
    '##################',
    '##################',
    '.#######..#######.',
    '..#####....#####..',
    '...###......###...',
    '....##......##....',
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / 18;
    final cellHeight = size.height / 12;
    final bodyPaint = Paint()
      ..color = color
      ..isAntiAlias = false;
    final detailPaint = Paint()
      ..color = detailColor
      ..isAntiAlias = false;

    for (var y = 0; y < _shape.length; y++) {
      for (var x = 0; x < _shape[y].length; x++) {
        if (_shape[y][x] == '#') {
          canvas.drawRect(
            Rect.fromLTWH(x * cellWidth, y * cellHeight, cellWidth, cellHeight),
            bodyPaint,
          );
        }
      }
    }

    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 4, 4, 1, 5);
    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 2, 6, 5, 1);
    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 8, 8, 1, 1);
    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 9, 8, 1, 1);
    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 13, 4, 1, 1);
    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 12, 5, 1, 1);
    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 14, 5, 1, 1);
    _drawBlock(canvas, detailPaint, cellWidth, cellHeight, 13, 6, 1, 1);
  }

  void _drawBlock(
    Canvas canvas,
    Paint paint,
    double cellWidth,
    double cellHeight,
    int x,
    int y,
    int width,
    int height,
  ) {
    canvas.drawRect(
      Rect.fromLTWH(
        x * cellWidth,
        y * cellHeight,
        width * cellWidth,
        height * cellHeight,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _PixelGamepadPainter oldDelegate) {
    return color != oldDelegate.color || detailColor != oldDelegate.detailColor;
  }
}
