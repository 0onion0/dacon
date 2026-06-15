import 'package:flutter/material.dart';

/// 실제 지도 SDK(flutter_map 등) 연동 전, 슬로프 느낌을 주는
/// 가상의 지도 배경. 그라데이션 + 슬로프 라인 + 나무 아이콘으로 구성.
class MockMapBackground extends StatelessWidget {
  const MockMapBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B2735), Color(0xFF0B0D10)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: CustomPaint(painter: _SlopePainter(), child: Container()),
    );
  }
}

class _SlopePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final slopePaint = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (int i = -2; i < 6; i++) {
      final path = Path()
        ..moveTo(-size.width * 0.3 + i * size.width * 0.25, size.height)
        ..lineTo(size.width * 0.5 + i * size.width * 0.25, -size.height * 0.2);
      canvas.drawPath(path, slopePaint);
    }

    final treePaint = Paint()..color = const Color(0xFF1E3A2A).withOpacity(0.6);
    const treeSpots = [
      Offset(0.15, 0.18),
      Offset(0.85, 0.12),
      Offset(0.08, 0.55),
      Offset(0.92, 0.48),
      Offset(0.4, 0.9),
      Offset(0.75, 0.92),
    ];
    for (final spot in treeSpots) {
      canvas.drawCircle(
        Offset(size.width * spot.dx, size.height * spot.dy),
        18,
        treePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
