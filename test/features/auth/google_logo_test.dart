import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/features/auth/presentation/google_logo.dart';

void main() {
  test('parses the Google mark into its 48 × 48 box', () {
    final red = svgPath(
      'M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 '
      '14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z',
    );
    final b = red.getBounds();
    expect(b.top, closeTo(0, 0.01));
    expect(b.left, closeTo(2.56, 0.01));
    expect(b.right, closeTo(40.06, 0.01));
    // Smooth curve (s) and implicit line-to after M.
    final yellow = svgPath('M10 28c-1 0-2-1-2-2s1-2 2-2 4 4 6 6 8 8 10 10z')
        .getBounds();
    expect(yellow.width, greaterThan(0));
  });

  testWidgets('paints without errors', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Center(child: GoogleLogo(size: 48))),
    );
    expect(tester.getSize(find.byType(GoogleLogo)), const Size(48, 48));
    expect(tester.takeException(), isNull);
  });
}
