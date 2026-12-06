// Renders the launcher icons and launch images from `LogoPainter`, so the
// app icon always matches the in-app logo. Run from `mobile/`:
//
//   flutter test tool/generate_app_icons_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/widgets/brand.dart';

Future<void> _render(
  String path,
  int px,
  LogoStyle style, {
  double pinScale = 1,
}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  LogoPainter(
    style: style,
    pinScale: pinScale,
  ).paint(canvas, Size.square(px.toDouble()));
  final image = await recorder.endRecording().toImage(px, px);
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  File(path)
    ..createSync(recursive: true)
    ..writeAsBytesSync(png!.buffer.asUint8List());
}

void main() {
  test('generate app icons', () async {
    const res = 'android/app/src/main/res';
    const densities = {
      'mdpi': 1.0,
      'hdpi': 1.5,
      'xhdpi': 2.0,
      'xxhdpi': 3.0,
      'xxxhdpi': 4.0,
    };
    for (final MapEntry(key: d, value: k) in densities.entries) {
      await _render(
        '$res/mipmap-$d/ic_launcher.png',
        (48 * k).round(),
        LogoStyle.rounded,
      );
      // Adaptive layers are 108 dp; the pin stays inside the 66 dp safe zone.
      await _render(
        '$res/mipmap-$d/ic_launcher_foreground.png',
        (108 * k).round(),
        LogoStyle.adaptiveForeground,
        pinScale: 0.72,
      );
      await _render(
        '$res/mipmap-$d/ic_launcher_background.png',
        (108 * k).round(),
        LogoStyle.adaptiveBackground,
      );
    }
    // 96 dp logo centred on the launch background.
    await _render('$res/drawable-xxxhdpi/launch_logo.png', 384, LogoStyle.pin);

    const ios = 'ios/Runner/Assets.xcassets';
    final names = Directory('$ios/AppIcon.appiconset')
        .listSync()
        .map((f) => f.uri.pathSegments.last)
        .where((n) => n.endsWith('.png'));
    for (final name in names) {
      // Icon-App-83.5x83.5@2x.png → 83.5 × 2
      final m = RegExp(r'(\d+(?:\.\d+)?)x[\d.]+@(\d)x').firstMatch(name)!;
      final px = (double.parse(m[1]!) * int.parse(m[2]!)).round();
      await _render('$ios/AppIcon.appiconset/$name', px, LogoStyle.square);
    }
    for (final (suffix, px) in [('', 128), ('@2x', 256), ('@3x', 384)]) {
      await _render(
        '$ios/LaunchImage.imageset/LaunchImage$suffix.png',
        px,
        LogoStyle.pin,
      );
    }
  });
}
