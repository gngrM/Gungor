// Share service - captures pitch widget as image and shares via OS share sheet
import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../squads/domain/squad_model.dart';

class ShareService {
  /// Share a squad's pitch image via the OS share sheet
  Future<void> shareSquad(
    BuildContext context,
    GlobalKey pitchKey,
    SquadModel squad,
  ) async {
    final imageBytes = await _captureWidget(pitchKey);
    if (imageBytes == null) {
      throw Exception('Gorsel yakalanamadi');
    }

    // Save to temp file
    final tempDir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${tempDir.path}/kadro_${squad.name}_$timestamp.png');
    await file.writeAsBytes(imageBytes);

    // Share via OS share sheet
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        text: '${squad.name} - ${squad.formationType} dizilisi',
        subject: 'Hali Saha Kadro',
      ),
    );
  }

  /// Save a squad's pitch image to gallery (temp file for now)
  Future<String> saveToGallery(
    GlobalKey pitchKey,
    SquadModel squad,
  ) async {
    final imageBytes = await _captureWidget(pitchKey);
    if (imageBytes == null) {
      throw Exception('Gorsel yakalanamadi');
    }

    final tempDir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${tempDir.path}/kadro_${squad.name}_$timestamp.png');
    await file.writeAsBytes(imageBytes);
    return file.path;
  }

  /// Capture a widget tree as a PNG image
  Future<Uint8List?> _captureWidget(GlobalKey key) async {
    try {
      final boundary =
          key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return null;

      // Capture at 3x resolution for high quality
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      debugPrint('Screenshot capture error: $e');
      return null;
    }
  }
}
