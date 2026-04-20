// Saha uzerinde tek bir oyuncuyu temsil eden token widget'i
// Forma rengi, numara, isim ve secim durumu icerir
// Bos slot icin kesikli daire ve "+" ikonu gosterilir
import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Oyuncu token'i icin gerekli veri modeli.
/// Forma numarasi, isim ve forma rengi bilgilerini tasir.
class PlayerTokenData {
  final int? jerseyNumber;
  final String? playerName;
  final Color jerseyColor;

  const PlayerTokenData({
    this.jerseyNumber,
    this.playerName,
    required this.jerseyColor,
  });
}

/// Saha uzerinde tek bir oyuncuyu gosteren widget.
///
/// Dairesel tasarim: forma rengi arkaplan, beyaz numara, alt kisimda isim.
/// [isEmpty] true ise bos slot gosterilir (kesikli daire + "+" ikonu).
/// [isSelected] true ise secili durumu vurgulanir (parlak kenarlık).
/// Boyut yaklasik 44x56 mantiksal piksel.
class PlayerTokenWidget extends StatelessWidget {
  /// Oyuncu verisi (numara, isim, forma rengi)
  final PlayerTokenData data;

  /// Oyuncu secili mi? Secili ise vurgulu kenarlık gosterilir.
  final bool isSelected;

  /// Bos slot mu? Bos ise kesikli daire ve "+" ikonu gosterilir.
  final bool isEmpty;

  /// Token'a tiklandiginda cagrilir
  final VoidCallback? onTap;

  /// Token boyutlari (mantiksal piksel)
  static const double tokenDiameter = 44.0;
  static const double totalHeight = 56.0;
  static const double nameFontSize = 9.0;
  static const double numberFontSize = 16.0;

  const PlayerTokenWidget({
    super.key,
    required this.data,
    this.isSelected = false,
    this.isEmpty = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: tokenDiameter + 8, // Isim tasma payi
        height: totalHeight,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Forma / daire kismi
            isEmpty ? _buildEmptySlot() : _buildPlayerCircle(),
            const SizedBox(height: 2),
            // Oyuncu ismi (bos slot icin "Bos" yazilir)
            _buildPlayerName(),
          ],
        ),
      ),
    );
  }

  /// Dolu oyuncu token'i - dairesel forma rengi ile numara
  Widget _buildPlayerCircle() {
    return Container(
      width: tokenDiameter,
      height: tokenDiameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // Secili ise parlak kenarlık
        border: isSelected
            ? Border.all(color: Colors.amber, width: 2.5)
            : Border.all(color: Colors.white.withAlpha(100), width: 1.5),
        // Golge efekti
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(60),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          if (isSelected)
            BoxShadow(
              color: Colors.amber.withAlpha(80),
              blurRadius: 8,
              spreadRadius: 1,
            ),
        ],
      ),
      child: CustomPaint(
        painter: _JerseyPainter(jerseyColor: data.jerseyColor),
        child: Center(
          child: Text(
            data.jerseyNumber?.toString() ?? '?',
            style: const TextStyle(
              color: Colors.white,
              fontSize: numberFontSize,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(
                  color: Colors.black54,
                  blurRadius: 2,
                  offset: Offset(0.5, 0.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Bos slot gosterimi - kesikli daire ve "+" ikonu
  Widget _buildEmptySlot() {
    return CustomPaint(
      painter: _DashedCirclePainter(
        color: Colors.white.withAlpha(150),
        strokeWidth: 1.5,
        dashLength: 4,
        gapLength: 3,
      ),
      child: SizedBox(
        width: tokenDiameter,
        height: tokenDiameter,
        child: Center(
          child: Icon(
            Icons.add,
            color: Colors.white.withAlpha(180),
            size: 20,
          ),
        ),
      ),
    );
  }

  /// Oyuncu ismi - 8 karaktere kisaltilir
  Widget _buildPlayerName() {
    final name = isEmpty
        ? 'Bos'
        : _truncateName(data.playerName ?? '');

    return Text(
      name,
      style: TextStyle(
        color: Colors.white.withAlpha(230),
        fontSize: nameFontSize,
        fontWeight: FontWeight.w500,
        shadows: const [
          Shadow(
            color: Colors.black54,
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.clip,
      textAlign: TextAlign.center,
    );
  }

  /// Ismi 8 karaktere kisaltir, uzunsa "..." ekler
  String _truncateName(String name) {
    if (name.length <= 8) return name;
    return '${name.substring(0, 8)}...';
  }
}

/// Basit forma/tisort silueti cizen CustomPainter.
/// Dairesel token icinde forma rengi arkaplan olusturur.
class _JerseyPainter extends CustomPainter {
  final Color jerseyColor;

  const _JerseyPainter({required this.jerseyColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Dairesel clip
    canvas.save();
    final clipPath = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    canvas.clipPath(clipPath);

    // Ana forma rengi arkaplan
    final bgPaint = Paint()..color = jerseyColor;
    canvas.drawCircle(center, radius, bgPaint);

    // Tisort silueti - basit omuz ve yaka cizgileri
    final shirtPath = Path();

    // Yaka (V seklinde)
    final neckWidth = size.width * 0.18;
    final neckDepth = size.height * 0.22;
    shirtPath.moveTo(center.dx - neckWidth, size.height * 0.08);
    shirtPath.lineTo(center.dx, size.height * 0.08 + neckDepth);
    shirtPath.lineTo(center.dx + neckWidth, size.height * 0.08);

    // Omuz cizgileri
    final shoulderPaint = Paint()
      ..color = Colors.white.withAlpha(30)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawPath(shirtPath, shoulderPaint);

    // Alt gradyan (hafif karanlik efekti)
    final bottomGradient = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          Colors.black.withAlpha(40),
        ],
        stops: const [0.6, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, bottomGradient);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _JerseyPainter oldDelegate) {
    return oldDelegate.jerseyColor != jerseyColor;
  }
}

/// Kesikli (dashed) daire cizen CustomPainter.
/// Bos slot gosterimi icin kullanilir.
class _DashedCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  const _DashedCirclePainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.dashLength = 4.0,
    this.gapLength = 3.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - strokeWidth;
    final circumference = 2 * math.pi * radius;
    final dashCount = (circumference / (dashLength + gapLength)).floor();

    for (var i = 0; i < dashCount; i++) {
      final startAngle = (i * (dashLength + gapLength)) / radius;
      final sweepAngle = dashLength / radius;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCirclePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
