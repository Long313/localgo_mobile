import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/theme/app_theme.dart';
import 'package:localgo/core/widgets/brand.dart';

Widget _app(Widget child, {bool reduceMotion = false}) => MaterialApp(
  theme: AppTheme.light(),
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  testWidgets('logo and wordmark', (tester) async {
    await tester.pumpWidget(_app(const LocalGoWordmark()));
    expect(find.bySemanticsLabel('Logo LocalGo'), findsOneWidget);
    expect(find.text('LocalGo'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('every logo style paints', (tester) async {
    await tester.pumpWidget(
      _app(
        Wrap(
          children: [
            for (final style in LogoStyle.values)
              CustomPaint(
                size: const Size.square(64),
                painter: LogoPainter(style: style),
              ),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  test('skyline has the three landmarks inside its box', () {
    final bounds = LogoPainter.skylinePath().getBounds();
    expect(bounds.left, greaterThanOrEqualTo(0));
    expect(bounds.right, lessThanOrEqualTo(100));
    expect(bounds.bottom, 60);
    // Bitexco is the tallest.
    expect(bounds.top, lessThan(10));
  });

  testWidgets('loader walks, announces itself, and shows a message', (
    tester,
  ) async {
    await tester.pumpWidget(_app(const TravelLoader(message: 'Đang tải…')));
    expect(find.bySemanticsLabel('Đang tải…'), findsOneWidget);
    expect(find.text('Đang tải…'), findsOneWidget);
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pump(const Duration(milliseconds: 450));
    expect(tester.takeException(), isNull);
  });

  testWidgets('loader stands still with reduce motion', (tester) async {
    await tester.pumpWidget(
      _app(const CenteredTravelLoader(), reduceMotion: true),
    );
    expect(find.bySemanticsLabel('Đang tải'), findsOneWidget);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
