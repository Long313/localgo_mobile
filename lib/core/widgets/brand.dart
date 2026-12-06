import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/app_tokens.dart';

/// Brand artwork drawn in code (no image assets, no extra packages):
/// - [LocalGoLogo]: a map pin whose head shows a sunset over three landmarks —
///   Khuê Văn Các (Hà Nội), Ngọ Môn (Huế) and Bitexco Tower (TP.HCM).
/// - [LocalGoWordmark]: logo + "LocalGo".
/// - [TravelLoader]: a backpacker walking along a road (loading indicator).
///
/// The app icons are rendered from the same painter by
/// `tool/generate_app_icons_test.dart`.
class LocalGoLogo extends StatelessWidget {
  const LocalGoLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Logo LocalGo',
      image: true,
      child: CustomPaint(size: Size.square(size), painter: const LogoPainter()),
    );
  }
}

/// Logo + name, e.g. on the splash screen.
class LocalGoWordmark extends StatelessWidget {
  const LocalGoWordmark({super.key, this.logoSize = 96});

  final double logoSize;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.headlineMedium
        ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.5);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        LocalGoLogo(size: logoSize),
        const SizedBox(height: AppSpacing.md),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Local',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
              const TextSpan(
                text: 'Go',
                style: TextStyle(color: AppColors.secondary),
              ),
            ],
          ),
          style: style,
        ),
      ],
    );
  }
}

/// How the logo is laid out.
enum LogoStyle {
  /// Pin only, transparent around it (in-app).
  pin,

  /// Pin on a full-bleed ocean square (iOS icon, Android adaptive layers).
  square,

  /// Pin on a rounded ocean square (Android legacy launcher icon).
  rounded,

  /// Android adaptive icon layers: the white pin alone / the ocean alone.
  adaptiveForeground,
  adaptiveBackground,
}

class LogoPainter extends CustomPainter {
  const LogoPainter({this.style = LogoStyle.pin, this.pinScale = 1});

  final LogoStyle style;

  /// Shrinks the pin inside the canvas (adaptive icons need a safe zone).
  final double pinScale;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    canvas.save();
    canvas.translate((size.width - s) / 2, (size.height - s) / 2);
    final square = Offset.zero & Size.square(s);

    if (const {
      LogoStyle.square,
      LogoStyle.rounded,
      LogoStyle.adaptiveBackground,
    }.contains(style)) {
      final bg = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.deepSea],
        ).createShader(square);
      if (style == LogoStyle.rounded) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(square, Radius.circular(s * 0.22)),
          bg,
        );
      } else {
        canvas.drawRect(square, bg);
      }
    }

    if (style == LogoStyle.adaptiveBackground) {
      canvas.restore();
      return;
    }

    // Pin geometry: head radius R, tail tip 1.55 R below the centre.
    final onBackground = style != LogoStyle.pin;
    final r = s * (onBackground ? 0.30 : 0.36) * pinScale;
    final center = Offset(s / 2, s / 2 - r * 0.42);
    final pin = _pinPath(center, r);

    if (onBackground) {
      canvas.drawShadow(pin, AppColors.deepSea, s * 0.02, false);
    }
    canvas.drawPath(
      pin,
      Paint()..color = onBackground ? Colors.white : AppColors.primary,
    );

    // Pin head window: sunset sky, sun, skyline, river.
    final inner = r * 0.82;
    final window = Rect.fromCircle(center: center, radius: inner);
    canvas.save();
    canvas.clipPath(Path()..addOval(window));
    canvas.drawRect(
      window,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.sunrise, AppColors.secondary],
        ).createShader(window),
    );
    canvas.drawCircle(
      center.translate(inner * 0.28, -inner * 0.18),
      inner * 0.30,
      Paint()..color = AppColors.sunLight,
    );

    // Skyline: 100 × 60 units, ground at y = 60, placed in the lower half.
    final width = inner * 2 * 0.98;
    final unit = width / 100;
    final ground = center.dy + inner * 0.50;
    canvas.save();
    canvas.translate(center.dx - width / 2, ground - 60 * unit);
    canvas.scale(unit);
    canvas.drawPath(skylinePath(), Paint()..color = AppColors.deepSea);
    canvas.restore();

    // River (Hồ Gươm / sông Hương / sông Sài Gòn) with two wave lines.
    canvas.drawRect(
      Rect.fromLTRB(window.left, ground, window.right, window.bottom),
      Paint()..color = AppColors.primary,
    );
    final wave = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = math.max(1, inner * 0.045);
    for (final (dy, half) in [(0.14, 0.35), (0.27, 0.22)]) {
      final y = ground + inner * dy;
      canvas.drawLine(
        Offset(center.dx - inner * half, y),
        Offset(center.dx + inner * half, y),
        wave,
      );
    }
    canvas.restore();
    canvas.restore();
  }

  /// Circle head + tapered tail ending at a point below.
  static Path _pinPath(Offset c, double r) {
    const a = 0.72; // radians from straight down where the tail leaves the head
    final tip = c.translate(0, r * 1.55);
    final left = c.translate(-r * math.sin(a), r * math.cos(a));
    final right = c.translate(r * math.sin(a), r * math.cos(a));
    final tail = Path()
      ..moveTo(left.dx, left.dy)
      ..quadraticBezierTo(c.dx - r * 0.25, c.dy + r * 1.2, tip.dx, tip.dy)
      ..quadraticBezierTo(c.dx + r * 0.25, c.dy + r * 1.2, right.dx, right.dy)
      ..close();
    return Path.combine(
      PathOperation.union,
      Path()..addOval(Rect.fromCircle(center: c, radius: r)),
      tail,
    );
  }

  /// Three landmark silhouettes in a 100 × 60 box (y down, ground at 60).
  static Path skylinePath() => _skyline;
  static final Path _skyline = _buildSkyline();

  static Path _buildSkyline() {
    Path rect(double l, double t, double r, double b) =>
        Path()..addRect(Rect.fromLTRB(l, t, r, b));
    Path union(Iterable<Path> parts) =>
        parts.reduce((a, b) => Path.combine(PathOperation.union, a, b));
    Path minus(Path a, Iterable<Path> holes) =>
        Path.combine(PathOperation.difference, a, union(holes));

    Path arch(double cx, double top, double w, [double bottom = 60]) => Path()
      ..moveTo(cx - w / 2, bottom)
      ..lineTo(cx - w / 2, top + w / 2)
      ..arcToPoint(
        Offset(cx + w / 2, top + w / 2),
        radius: Radius.circular(w / 2),
      )
      ..lineTo(cx + w / 2, bottom)
      ..close();

    /// Vietnamese curved roof: concave slopes and upturned corners (đầu đao).
    /// [y] = eave line, [h] = height to the ridge, [flick] = corner lift.
    Path roof(double x1, double x2, double y, double h, double flick) {
      final w = x2 - x1;
      final ridgeL = x1 + w * 0.24, ridgeR = x2 - w * 0.24;
      return Path()
        ..moveTo(x1, y - flick)
        ..quadraticBezierTo(x1 + w * 0.08, y + 0.4, x1 + w * 0.18, y + 0.4)
        ..lineTo(x2 - w * 0.18, y + 0.4)
        ..quadraticBezierTo(x2 - w * 0.08, y + 0.4, x2, y - flick)
        ..quadraticBezierTo(x2 - w * 0.12, y - h * 0.35, ridgeR, y - h)
        ..lineTo(ridgeL, y - h)
        ..quadraticBezierTo(x1 + w * 0.12, y - h * 0.35, x1, y - flick)
        ..close();
    }

    // ---- Khuê Văn Các (Văn Miếu – Quốc Tử Giám, Hà Nội): four brick pillars,
    // a balustraded wooden storey with the round "sun" window, two tiers of
    // curved roofs with a gourd finial.
    final window = Path()
      ..addOval(Rect.fromCircle(center: const Offset(20, 36.4), radius: 3.4));
    final windowBars = union([
      Path()
        ..addOval(Rect.fromCircle(center: const Offset(20, 36.4), radius: 1)),
      for (var i = 0; i < 4; i++)
        (Path()..addRect(const Rect.fromLTRB(19.7, 32.6, 20.3, 40.2)))
            .transform(
              (Matrix4.identity()
                    ..translateByDouble(20, 36.4, 0, 1)
                    ..rotateZ(i * math.pi / 4)
                    ..translateByDouble(-20, -36.4, 0, 1))
                  .storage,
            ),
    ]);
    final khue = minus(
      union([
        rect(8.5, 45.5, 13.5, 60), // pillars (front pair)
        rect(26.5, 45.5, 31.5, 60),
        rect(7.5, 44, 32.5, 46.2), // beam
        rect(10, 41.6, 30, 44.2), // balustrade
        roof(4, 36, 44.2, 2.6, 2), // lower roof
        rect(13, 31.5, 27, 41.8), // wooden storey
        roof(7, 33, 31.8, 4.2, 2.6), // upper roof
        roof(12, 28, 27.8, 2.6, 1.6),
        Path()..addOval(
          Rect.fromCircle(center: const Offset(20, 24.2), radius: 1.1),
        ),
        rect(19.6, 22, 20.4, 25.3),
      ]),
      [
        Path.combine(PathOperation.difference, window, windowBars),
        for (final x in [12, 15, 18, 21, 24, 27])
          rect(x.toDouble(), 42.4, x + 1.2, 43.6),
      ],
    );

    // ---- Ngọ Môn (Đại Nội Huế): long gate wall with five doors (three in the
    // middle, one on each wing) and Lầu Ngũ Phụng above — a colonnaded storey
    // under a wide roof, and a taller central pavilion.
    final ngo = minus(
      union([
        rect(36, 49, 72, 60), // wall
        rect(34.5, 47.8, 73.5, 49.4), // wall coping
        rect(42, 42.5, 66, 48), // colonnade storey
        roof(38.5, 69.5, 43, 3.2, 2),
        rect(47.5, 36, 60.5, 40.2), // upper pavilion
        roof(44, 64, 36.4, 4, 2.4),
        rect(53.6, 30.6, 54.4, 32.6), // ridge ornament
      ]),
      [
        arch(54, 51.2, 4.4), // central door (the King's)
        arch(48.4, 52.6, 3.2),
        arch(59.6, 52.6, 3.2),
        arch(39.6, 54, 2.6), // wing doors
        arch(68.4, 54, 2.6),
        for (var x = 43.6; x < 65; x += 2.6) rect(x, 44.2, x + 1, 47.4),
        for (final x in [49.5, 52.5, 55.5, 58.5]) rect(x, 37.2, x + 1, 39.6),
      ],
    );

    // ---- Bitexco Financial Tower (TP.HCM): lotus-bud tower narrowing to a
    // point, glass fins, and the helipad jutting out at the 52nd floor.
    final tower = Path()
      ..moveTo(77.4, 60)
      ..lineTo(77.6, 44)
      ..cubicTo(77.9, 26, 80.8, 12, 83.6, 3.5)
      ..cubicTo(86.4, 12, 89.3, 26, 89.6, 44)
      ..lineTo(89.8, 60)
      ..close();
    final bitexco = minus(
      union([
        tower,
        Path()..addRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTRB(85.5, 22.6, 97, 24.8),
            const Radius.circular(1.1),
          ),
        ),
        Path()
          ..moveTo(86, 24.6)
          ..lineTo(93, 24.6)
          ..lineTo(87, 28.5)
          ..close(),
      ]),
      [
        for (final x in [80.2, 83.2, 86.2]) rect(x, 31, x + 0.55, 58),
        rect(78.4, 44.5, 89, 45.1),
      ],
    );

    return union([khue, ngo, bitexco]);
  }

  @override
  bool shouldRepaint(covariant LogoPainter old) =>
      old.style != style || old.pinScale != pinScale;
}

/// Loading indicator: a backpacker walking along a road. Respects "reduce
/// motion" (shows a still frame). Use instead of a full-area spinner; keep
/// small spinners inside buttons.
class TravelLoader extends StatefulWidget {
  const TravelLoader({super.key, this.size = 96, this.message});

  /// Width; height is two thirds of it.
  final double size;
  final String? message;

  @override
  State<TravelLoader> createState() => _TravelLoaderState();
}

class _TravelLoaderState extends State<TravelLoader>
    with SingleTickerProviderStateMixin {
  late final _walk = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _walk.stop();
    } else if (!_walk.isAnimating) {
      _walk.repeat();
    }
  }

  @override
  void dispose() {
    _walk.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final message = widget.message;
    return Semantics(
      label: message ?? l10n.loading,
      liveRegion: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RepaintBoundary(
            child: CustomPaint(
              size: Size(widget.size, widget.size * 2 / 3),
              painter: BackpackerPainter(
                progress: _walk,
                body: scheme.onSurface,
                road: scheme.outlineVariant,
              ),
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.sm),
            ExcludeSemantics(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// [TravelLoader] centred in the available space.
class CenteredTravelLoader extends StatelessWidget {
  const CenteredTravelLoader({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: TravelLoader(message: message),
    ),
  );
}

class BackpackerPainter extends CustomPainter {
  BackpackerPainter({
    required this.progress,
    required this.body,
    required this.road,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final Color body;
  final Color road;

  @override
  void paint(Canvas canvas, Size size) {
    // Drawn in a 120 × 80 box.
    final k = math.min(size.width / 120, size.height / 80);
    canvas.save();
    canvas.translate((size.width - 120 * k) / 2, (size.height - 80 * k) / 2);
    canvas.scale(k);

    final t = progress.value;
    final phase = t * 2 * math.pi;
    final bob = -(math.sin(phase * 2).abs()) * 1.6;

    // Sun and the road passing by.
    canvas.drawCircle(
      const Offset(98, 20),
      8,
      Paint()..color = AppColors.sunrise.withValues(alpha: 0.55),
    );
    final dash = Paint()
      ..color = road
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(4, 72), const Offset(116, 72), dash);
    for (var i = 0; i < 9; i++) {
      final x = ((i * 16 - t * 16) % 144) - 12;
      canvas.drawLine(Offset(x, 78), Offset(x + 7, 78), dash);
    }

    final limb = Paint()
      ..color = body
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final far = Paint()
      ..color = body.withValues(alpha: 0.45)
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final hip = Offset(58, 47 + bob);
    final shoulder = Offset(62, 28 + bob);
    final swing = math.sin(phase) * 0.5;

    Offset at(Offset from, double angle, double length) =>
        from + Offset(math.sin(angle) * length, math.cos(angle) * length);

    void leg(double angle, Paint paint) {
      // The knee bends while the leg swings forward.
      final knee = at(hip, angle, 12);
      final bend = angle < 0 ? -0.35 : 0.0;
      final foot = at(knee, angle + bend, 12);
      canvas.drawPath(
        Path()
          ..moveTo(hip.dx, hip.dy)
          ..lineTo(knee.dx, knee.dy)
          ..lineTo(foot.dx, foot.dy)
          ..lineTo(foot.dx + 4, foot.dy),
        paint,
      );
    }

    void arm(double angle, Paint paint) {
      final elbow = at(shoulder, angle, 8);
      final hand = at(elbow, angle - 0.4, 8);
      canvas.drawPath(
        Path()
          ..moveTo(shoulder.dx, shoulder.dy)
          ..lineTo(elbow.dx, elbow.dy)
          ..lineTo(hand.dx, hand.dy),
        paint,
      );
    }

    // Far side first.
    leg(-swing, far);
    arm(swing * 0.9, far);

    // Backpack (sunset orange) with a rolled mat on top.
    canvas.save();
    canvas.translate(0, bob);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(43, 27, 57, 47),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.secondary,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(42, 22, 57, 27.5),
        const Radius.circular(2.75),
      ),
      Paint()..color = AppColors.primary,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(45, 36, 55, 43),
        const Radius.circular(2),
      ),
      Paint()..color = AppColors.sunrise,
    );
    canvas.restore();

    // Torso, strap and head with a cap.
    canvas.drawLine(hip, shoulder, limb..strokeWidth = 5.5);
    limb.strokeWidth = 4.5;
    canvas.drawLine(
      shoulder.translate(-1, 2),
      Offset(56, 40 + bob),
      Paint()
        ..color = AppColors.deepSea
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
    final head = Offset(65, 18 + bob);
    canvas.drawCircle(head, 6, Paint()..color = body);
    canvas.drawPath(
      Path()
        ..addArc(
          Rect.fromCircle(center: head.translate(0, -1), radius: 6.5),
          math.pi,
          math.pi,
        )
        ..lineTo(head.dx + 11, head.dy - 1)
        ..lineTo(head.dx - 6.5, head.dy - 1)
        ..close(),
      Paint()..color = AppColors.primary,
    );

    // Near side on top.
    leg(swing, limb);
    arm(-swing * 0.9, limb);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant BackpackerPainter old) =>
      old.body != body || old.road != road;
}
