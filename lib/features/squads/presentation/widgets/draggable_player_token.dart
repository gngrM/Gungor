// Suruklenebilit oyuncu token widget'i
// LongPressDraggable ile uzun basma sonrasi surukle-birak destegi
// Saha sinirlari icinde normalize koordinat degisikliklerini raporlar
import 'package:flutter/material.dart';

import 'player_token_widget.dart';

/// Suruklenebilir oyuncu token'i.
///
/// [LongPressDraggable] ile sarilir: uzun basma ile surukleme baslar.
/// Surukleme sirasinda token 1.2x buyutulur ve golge eklenir.
/// [onPositionChanged] callback'i ile normalize edilmis koordinatlar
/// (0.0-1.0 araligi) raporlanir.
/// Saha sinirlari disina cikilmasi engellenir.
class DraggablePlayerToken extends StatelessWidget {
  /// Oyuncu token verisi
  final PlayerTokenData data;

  /// Saha uzerindeki normalize X koordinati (0.0 = sol, 1.0 = sag)
  final double normalizedX;

  /// Saha uzerindeki normalize Y koordinati (0.0 = ust, 1.0 = alt)
  final double normalizedY;

  /// Oyuncu secili mi?
  final bool isSelected;

  /// Bos slot mu?
  final bool isEmpty;

  /// Token'a tiklandiginda cagrilir
  final VoidCallback? onTap;

  /// Surukleme sonrasi yeni pozisyon bildirilir (normalize koordinatlar)
  final void Function(double x, double y)? onPositionChanged;

  /// Saha boyutu - koordinat hesaplamasi icin gerekli
  /// Bu deger parent widget tarafindan saglanmalidir
  final Size pitchSize;

  const DraggablePlayerToken({
    super.key,
    required this.data,
    required this.normalizedX,
    required this.normalizedY,
    required this.pitchSize,
    this.isSelected = false,
    this.isEmpty = false,
    this.onTap,
    this.onPositionChanged,
  });

  @override
  Widget build(BuildContext context) {
    final token = PlayerTokenWidget(
      data: data,
      isSelected: isSelected,
      isEmpty: isEmpty,
      onTap: onTap,
    );

    // Bos slot suruklenmez, sadece tiklanabilir
    if (isEmpty) return token;

    return LongPressDraggable<PlayerTokenData>(
      data: data,
      delay: const Duration(milliseconds: 200),

      // Surukleme sirasinda parmak altinda gorunen widget
      // 1.2x buyutulmus, golge ekli, yarim saydam
      feedback: Transform.scale(
        scale: 1.2,
        child: Material(
          color: Colors.transparent,
          child: Opacity(
            opacity: 0.85,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(80),
                    blurRadius: 12,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: PlayerTokenWidget(
                data: data,
                isSelected: true, // Surukleme sirasinda her zaman secili gorun
              ),
            ),
          ),
        ),
      ),

      // Surukleme sirasinda orijinal konumda gorunen soluk yer tutucu
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: token,
      ),

      // Surukleme bitti - yeni pozisyonu hesapla ve bildir
      onDragEnd: (details) {
        if (onPositionChanged == null) return;
        _handleDragEnd(context, details);
      },

      child: token,
    );
  }

  /// Surukleme bittiginde yeni normalize koordinatlari hesaplar.
  /// Saha sinirlari disindaki degerleri 0.02-0.98 araligina kisitlar.
  void _handleDragEnd(BuildContext context, DraggableDetails details) {
    // Widget'in saha icindeki RenderBox'ini bul
    final renderBox = context.findAncestorRenderObjectOfType<RenderBox>();
    if (renderBox == null) return;

    // Surukleme bittigindeki global pozisyonu saha lokal koordinatina cevir
    final localOffset = renderBox.globalToLocal(details.offset);

    // Token merkezini hesapla (offset sol-ust kosedir)
    final centerX = localOffset.dx + (PlayerTokenWidget.tokenDiameter / 2);
    final centerY = localOffset.dy + (PlayerTokenWidget.totalHeight / 2);

    // Normalize koordinatlari hesapla (0.0 - 1.0)
    double newX = centerX / pitchSize.width;
    double newY = centerY / pitchSize.height;

    // Saha sinirlari icinde tut (kenar boslugu ile)
    newX = newX.clamp(0.02, 0.98);
    newY = newY.clamp(0.02, 0.98);

    onPositionChanged?.call(newX, newY);
  }
}

/// Saha uzerinde [DraggablePlayerToken] widget'larini konumlandirir.
///
/// Normalize koordinatlari (0.0-1.0) piksel koordinatlarina cevirir
/// ve [Positioned] widget'i ile saha uzerine yerlestirir.
/// Bu yardimci widget, [PitchWidget.overlayChildren] listesinde kullanilir.
class PositionedPlayerToken extends StatelessWidget {
  /// Normalize X koordinati (0.0 = sol, 1.0 = sag)
  final double normalizedX;

  /// Normalize Y koordinati (0.0 = ust/rakip kalesi, 1.0 = alt/kendi kalesi)
  final double normalizedY;

  /// Oyuncu token verisi
  final PlayerTokenData data;

  /// Oyuncu secili mi?
  final bool isSelected;

  /// Bos slot mu?
  final bool isEmpty;

  /// Token'a tiklandiginda cagrilir
  final VoidCallback? onTap;

  /// Pozisyon degisikliginde cagrilir
  final void Function(double x, double y)? onPositionChanged;

  const PositionedPlayerToken({
    super.key,
    required this.normalizedX,
    required this.normalizedY,
    required this.data,
    this.isSelected = false,
    this.isEmpty = false,
    this.onTap,
    this.onPositionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final pitchWidth = constraints.maxWidth;
        final pitchHeight = constraints.maxHeight;

        // Normalize koordinatlari piksel pozisyonuna cevir
        // Token merkezini hedef noktaya hizala
        final left = (normalizedX * pitchWidth) -
            (PlayerTokenWidget.tokenDiameter + 8) / 2;
        final top = (normalizedY * pitchHeight) -
            PlayerTokenWidget.totalHeight / 2;

        return Positioned(
          left: left,
          top: top,
          child: DraggablePlayerToken(
            data: data,
            normalizedX: normalizedX,
            normalizedY: normalizedY,
            pitchSize: Size(pitchWidth, pitchHeight),
            isSelected: isSelected,
            isEmpty: isEmpty,
            onTap: onTap,
            onPositionChanged: onPositionChanged,
          ),
        );
      },
    );
  }
}
