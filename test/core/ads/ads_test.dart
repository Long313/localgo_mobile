import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/ads/ads.dart';
import 'package:localgo/core/utils/format.dart';

void main() {
  test('ad positions in a list', () {
    final feed = [
      for (var i = 0; i < 30; i++)
        if (adAfter(i, first: 3, every: 8)) i,
    ];
    expect(feed, [3, 11, 19, 27]);
    expect(adAfter(1, first: 2, every: 10), isFalse);
    expect(adAfter(2, first: 2, every: 10), isTrue);
  });

  test('formats VND', () {
    expect(formatVnd(99000), '99.000 ₫');
    expect(formatVnd(1349000), '1.349.000 ₫');
    expect(formatVnd(500), '500 ₫');
  });

  testWidgets('a disabled ad slot takes no space', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Column(children: [NativeAdSlot(placement: AdPlacement.feed)]),
        ),
      ),
    );
    expect(find.text('Quảng cáo'), findsNothing);
    expect(tester.getSize(find.byType(NativeAdSlot)), Size.zero);
  });

  testWidgets('ad label', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AdLabel()));
    expect(find.text('Quảng cáo'), findsOneWidget);
    expect(find.bySemanticsLabel('Quảng cáo'), findsOneWidget);
  });
}
