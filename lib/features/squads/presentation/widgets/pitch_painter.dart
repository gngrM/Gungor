// Hali saha (kapalı saha) zemin cizimi icin CustomPainter
// Yesil gradyan zemin, beyaz cizgiler, orta daire, ceza sahalari ve kale alanlari
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Hali saha zeminini cizen CustomPainter.
///
/// Normalized koordinat sisteminde calisir (0,0 sol-ust, 1,1 sag-alt).
/// En-boy orani 3:4 (genislik:yukseklik) olarak tasarlanmistir.
/// [teamColor] parametresi ile sahaya hafif takim rengi tonu eklenebilir.
class PitchPainter extends CustomPainter {
  /// Takim rengine gore sahaya hafif ton eklemek icin kullanilir.
  /// null ise ek tinting uygulanmaz.
  final Color? teamColor;

  const PitchPainter({this.teamColor});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // --- Zemin: Koyu yesil -> acik yesil gradyan ---
    _drawGradientBackground(canvas, size);

    // --- Takim rengi tonu (cok dusuk opasite ile) ---
    if (teamColor != null) {
      final tintPaint = Paint()
        ..color = teamColor!.withAlpha(18) // ~7% opasite
        ..blendMode = BlendMode.srcOver;
      canvas.drawRect(Rect.fromLTWH(0, 0, w, h), tintPaint);
    }

    // --- Cim dokusu: yatay cizgiler (cok dusuk opasite) ---
    _drawGrassTexture(canvas, size);

    // --- Saha cizgileri ---
    final linePaint = Paint()
      ..color = AppColors.pitchLines.withAlpha(220) // ~86% opasite
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..isAntiAlias = true;

    // Dis sinir cizgisi
    _drawOuterBoundary(canvas, size, linePaint);

    // Orta cizgi (yatay)
    _drawCenterLine(canvas, size, linePaint);

    // Orta daire
    _drawCenterCircle(canvas, size, linePaint);

    // Alt ceza sahasi (kendi kale tarafi - y=0 tarafi)
    _drawPenaltyArea(canvas, size, linePaint, isBottom: true);

    // Ust ceza sahasi (rakip kale tarafi - y=1 tarafi)
    _drawPenaltyArea(canvas, size, linePaint, isBottom: false);

    // Alt kale alani
    _drawGoalArea(canvas, size, linePaint, isBottom: true);

    // Ust kale alani
    _drawGoalArea(canvas, size, linePaint, isBottom: false);

    // Kale cizgileri (saha dis kenarinda)
    _drawGoalPosts(canvas, size, linePaint);
  }

  /// Yesil gradyan zemin (pitchDark -> pitchLight -> pitchDark)
  void _drawGradientBackground(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..shader = ui.Gradient.linear(
        Offset.zero,
        Offset(0, size.height),
        [
          AppColors.pitchDark,
          AppColors.pitchLight,
          AppColors.pitchDark,
        ],
        [0.0, 0.5, 1.0],
      );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);
  }

  /// Cim dokusu efekti - yatay ince cizgiler
  void _drawGrassTexture(Canvas canvas, Size size) {
    final grassPaint = Paint()
      ..color = Colors.white.withAlpha(8) // ~3% opasite - cok hafif
      ..strokeWidth = 1.0;

    // Her 12 pikselde bir yatay cizgi
    const spacing = 12.0;
    final margin = size.width * 0.04;
    for (double y = margin; y < size.height - margin; y += spacing) {
      canvas.drawLine(
        Offset(margin, y),
        Offset(size.width - margin, y),
        grassPaint,
      );
    }
  }

  /// Dis sinir cizgisi - sahanin dis cercevesi
  void _drawOuterBoundary(Canvas canvas, Size size, Paint paint) {
    final margin = size.width * 0.04; // %4 kenar boslugu
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(margin, margin, size.width - 2 * margin, size.height - 2 * margin),
      const Radius.circular(4),
    );
    canvas.drawRRect(rect, paint);
  }

  /// Orta saha cizgisi
  void _drawCenterLine(Canvas canvas, Size size, Paint paint) {
    final margin = size.width * 0.04;
    final centerY = size.height / 2;
    canvas.drawLine(
      Offset(margin, centerY),
      Offset(size.width - margin, centerY),
      paint,
    );
  }

  /// Orta daire
  void _drawCenterCircle(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);
    // Daire yaricapi saha genisliginin ~%15'i
    final radius = size.width * 0.15;
    canvas.drawCircle(center, radius, paint);

    // Orta nokta (ici dolu)
    final dotPaint = Paint()
      ..color = AppColors.pitchLines.withAlpha(220)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 3.0, dotPaint);
  }

  /// Ceza sahasi dikdortgeni
  /// [isBottom] true ise alt (kendi kalesi), false ise ust (rakip kalesi)
  void _drawPenaltyArea(Canvas canvas, Size size, Paint paint, {required bool isBottom}) {
    final margin = size.width * 0.04;
    // Ceza sahasi genisligi: saha genisliginin ~%60'i, ortada konumlanir
    final penaltyWidth = size.width * 0.60;
    final penaltyHeight = size.height * 0.15;
    final left = (size.width - penaltyWidth) / 2;

    if (isBottom) {
      // Alt ceza sahasi (y=0 tarafi, kendi kalesi)
      final top = size.height - margin - penaltyHeight;
      canvas.drawRect(Rect.fromLTWH(left, top, penaltyWidth, penaltyHeight), paint);

      // Penalti noktasi
      final dotPaint = Paint()
        ..color = AppColors.pitchLines.withAlpha(200)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(size.width / 2, size.height - margin - penaltyHeight * 0.45),
        3.0,
        dotPaint,
      );
    } else {
      // Ust ceza sahasi (y=1 tarafi, rakip kalesi)
      final top = margin;
      canvas.drawRect(Rect.fromLTWH(left, top, penaltyWidth, penaltyHeight), paint);

      // Penalti noktasi
      final dotPaint = Paint()
        ..color = AppColors.pitchLines.withAlpha(200)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(size.width / 2, margin + penaltyHeight * 0.45),
        3.0,
        dotPaint,
      );
    }
  }

  /// Kale alani (ceza sahasinin icindeki kucuk alan)
  void _drawGoalArea(Canvas canvas, Size size, Paint paint, {required bool isBottom}) {
    final margin = size.width * 0.04;
    // Kale alani genisligi: saha genisliginin ~%30'u
    final goalAreaWidth = size.width * 0.30;
    final goalAreaHeight = size.height * 0.06;
    final left = (size.width - goalAreaWidth) / 2;

    if (isBottom) {
      final top = size.height - margin - goalAreaHeight;
      canvas.drawRect(Rect.fromLTWH(left, top, goalAreaWidth, goalAreaHeight), paint);
    } else {
      canvas.drawRect(Rect.fromLTWH(left, margin, goalAreaWidth, goalAreaHeight), paint);
    }
  }

  /// Kale direkleri (sahanin dis kenarinda kucuk dikdortgen)
  void _drawGoalPosts(Canvas canvas, Size size, Paint paint) {
    final margin = size.width * 0.04;
    final goalWidth = size.width * 0.20;
    final goalDepth = size.height * 0.02;
    final left = (size.width - goalWidth) / 2;

    final goalPaint = Paint()
      ..color = AppColors.pitchLines.withAlpha(180)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    // Alt kale (kendi kalesi)
    canvas.drawRect(
      Rect.fromLTWH(left, size.height - margin, goalWidth, goalDepth),
      goalPaint,
    );

    // Ust kale (rakip kalesi)
    canvas.drawRect(
      Rect.fromLTWH(left, margin - goalDepth, goalWidth, goalDepth),
      goalPaint,
    );
  }

  @override
  bool shouldRepaint(covariant PitchPainter oldDelegate) {
    return oldDelegate.teamColor != teamColor;
  }
}
