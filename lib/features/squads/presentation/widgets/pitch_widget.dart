// Hali saha zemin widget'i - PitchPainter'i saran StatelessWidget
// Stack yapisi ile oyuncu token'larini zemin uzerine yerlestirir
import 'package:flutter/material.dart';

import 'pitch_painter.dart';

/// Hali saha gorselini gosteren ana widget.
///
/// [PitchPainter] ile cizilen zemin uzerine [overlayChildren] ile
/// oyuncu token'lari gibi widget'lar yerlestirilebilir.
/// En-boy orani 3:4 (genislik:yukseklik) olarak sabitlenmistir.
/// [repaintBoundaryKey] ile ekran goruntusu almak icin RepaintBoundary
/// widget'ina erisim saglanir.
class PitchWidget extends StatelessWidget {
  /// Saha uzerine yerlestirilecek widget'lar (ornegin: Positioned oyuncu tokenlari)
  final List<Widget> overlayChildren;

  /// Takim rengi - sahaya hafif ton eklemek icin PitchPainter'a iletilir
  final Color? teamColor;

  /// Ekran goruntusu (screenshot) almak icin RepaintBoundary key'i
  final GlobalKey? repaintBoundaryKey;

  /// Saha kenar boslugu - overlay widget'lari icin kullanilabilir
  static const double pitchMarginRatio = 0.04;

  const PitchWidget({
    super.key,
    this.overlayChildren = const [],
    this.teamColor,
    this.repaintBoundaryKey,
  });

  @override
  Widget build(BuildContext context) {
    // 3:4 en-boy orani (genislik:yukseklik) - hali saha standardi
    return AspectRatio(
      aspectRatio: 3 / 4,
      child: RepaintBoundary(
        key: repaintBoundaryKey,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Zemin katmani - CustomPaint ile hali saha cizimi
              Positioned.fill(
                child: CustomPaint(
                  painter: PitchPainter(teamColor: teamColor),
                  // CustomPaint boyutu Stack'ten alir (Positioned.fill)
                  child: const SizedBox.expand(),
                ),
              ),
              // Overlay katmani - oyuncu tokenlari ve diger widget'lar
              ...overlayChildren,
            ],
          ),
        ),
      ),
    );
  }
}
