import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

enum CareArt { lab, scan, heart, home, family }

class CareArtwork extends StatelessWidget {
  const CareArtwork({
    required this.art,
    this.background = AppColors.accent,
    super.key,
  });

  final CareArt art;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: ColoredBox(
          color: background,
          child: CustomPaint(painter: _CarePainter(art)),
        ),
      ),
    );
  }
}

class _CarePainter extends CustomPainter {
  const _CarePainter(this.art);

  final CareArt art;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width, size.height) / 160;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    final pale = Paint()..color = const Color(0xFFD4EEE6);
    final teal = Paint()..color = AppColors.primary;
    final navy = Paint()..color = AppColors.navy;
    final white = Paint()..color = Colors.white;
    final gold = Paint()..color = AppColors.gold;
    canvas.drawCircle(const Offset(0, 0), 67, pale);
    canvas.drawCircle(const Offset(49, -47), 8, gold);
    canvas.drawCircle(const Offset(-53, 38), 5, gold);

    switch (art) {
      case CareArt.lab:
        canvas.save();
        canvas.rotate(-0.2);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-23, -52, 46, 104),
            const Radius.circular(20),
          ),
          white,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-18, 8, 36, 39),
            const Radius.circular(15),
          ),
          teal,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-25, -56, 50, 16),
            const Radius.circular(5),
          ),
          navy,
        );
        canvas.drawRect(const Rect.fromLTWH(-13, -19, 26, 5), gold);
        canvas.restore();
      case CareArt.scan:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-51, -50, 102, 98),
            const Radius.circular(25),
          ),
          white,
        );
        canvas.drawCircle(Offset.zero, 37, teal);
        canvas.drawCircle(Offset.zero, 23, pale);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-12, -9, 24, 50),
            const Radius.circular(12),
          ),
          navy,
        );
        canvas.drawCircle(const Offset(0, -18), 9, navy);
        canvas.drawRect(const Rect.fromLTWH(-37, 45, 74, 6), gold);
      case CareArt.heart:
        final heart = Path()
          ..moveTo(0, 42)
          ..cubicTo(-83, -5, -42, -58, 0, -24)
          ..cubicTo(42, -58, 83, -5, 0, 42)
          ..close();
        canvas.drawPath(heart, teal);
        final pulse = Path()
          ..moveTo(-38, 4)
          ..lineTo(-18, 4)
          ..lineTo(-9, -12)
          ..lineTo(2, 20)
          ..lineTo(12, -1)
          ..lineTo(38, -1);
        canvas.drawPath(
          pulse,
          white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      case CareArt.home:
        final roof = Path()
          ..moveTo(-52, -2)
          ..lineTo(0, -46)
          ..lineTo(52, -2)
          ..close();
        canvas.drawPath(roof, teal);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-40, -5, 80, 57),
            const Radius.circular(8),
          ),
          white,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-12, 21, 24, 31),
            const Radius.circular(5),
          ),
          navy,
        );
        canvas.drawRect(const Rect.fromLTWH(-4, 0, 8, 22), gold);
        canvas.drawRect(const Rect.fromLTWH(-11, 7, 22, 8), gold);
      case CareArt.family:
        canvas.drawCircle(const Offset(-20, -23), 17, teal);
        canvas.drawCircle(const Offset(22, -15), 14, navy);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-47, -1, 53, 54),
            const Radius.circular(26),
          ),
          teal,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(3, 5, 41, 48),
            const Radius.circular(20),
          ),
          navy,
        );
        canvas.drawCircle(const Offset(0, 12), 10, gold);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CarePainter oldDelegate) =>
      oldDelegate.art != art;
}
