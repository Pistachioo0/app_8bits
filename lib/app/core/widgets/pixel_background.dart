import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PixelBackground extends StatelessWidget {
  final Widget child;
  const PixelBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF172642), AppTheme.bgDark],
              ),
            ),
          ),
        ),
        Positioned(
          top: 34,
          left: 16,
          child: Opacity(
            opacity: 0.18,
            child: CustomPaint(
              painter: PixelCloudPainter(),
              size: const Size(120, 60),
            ),
          ),
        ),
        Positioned(
          top: 112,
          right: 20,
          child: Opacity(
            opacity: 0.12,
            child: CustomPaint(
              painter: PixelCloudPainter(),
              size: const Size(80, 40),
            ),
          ),
        ),
        const Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 24,
          child: CustomPaint(painter: PixelGroundPainter()),
        ),
        SafeArea(child: child),
      ],
    );
  }
}

class PixelCloudPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFE0E9F3);
    final blockWidth = size.width / 10;
    final blockHeight = size.height / 5;

    canvas.drawRect(
      Rect.fromLTWH(
        blockWidth * 2,
        blockHeight * 2,
        blockWidth * 6,
        blockHeight * 2,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(blockWidth, blockHeight * 3, blockWidth * 2, blockHeight),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        blockWidth * 7,
        blockHeight * 3,
        blockWidth * 2,
        blockHeight,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(blockWidth * 3, blockHeight, blockWidth * 4, blockHeight),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        blockWidth * 2,
        blockHeight * 4,
        blockWidth * 2,
        blockHeight,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        blockWidth * 6,
        blockHeight * 4,
        blockWidth * 2,
        blockHeight,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PixelGroundPainter extends CustomPainter {
  const PixelGroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final soil = Paint()..color = const Color(0xFF483D42);
    final grass = Paint()..color = const Color(0xFF6DA64B);
    final highlight = Paint()..color = AppTheme.primaryNeon;
    canvas.drawRect(Rect.fromLTWH(0, 9, size.width, size.height - 9), soil);
    canvas.drawRect(Rect.fromLTWH(0, 6, size.width, 7), grass);

    for (var x = 0.0; x < size.width; x += 24) {
      canvas.drawRect(Rect.fromLTWH(x, 2, 8, 8), grass);
      canvas.drawRect(Rect.fromLTWH(x + 8, 4, 8, 5), highlight);
      canvas.drawRect(Rect.fromLTWH(x + 16, 1, 8, 9), grass);
      canvas.drawRect(Rect.fromLTWH(x + 4, 16, 5, 4), soil);
    }
  }

  @override
  bool shouldRepaint(covariant PixelGroundPainter oldDelegate) => false;
}
