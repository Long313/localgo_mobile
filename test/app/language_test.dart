import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/app/app.dart';
import 'package:localgo/core/l10n/app_language.dart';
import 'package:localgo/l10n/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fakes.dart';

void main() {
  // `l10n` is global: leave it Vietnamese for the other tests.
  tearDown(() => setL10nLocale(const Locale('vi')));

  test('resolves the language: choice, then device, then English', () {
    expect(resolveAppLocale('ja', [const Locale('vi')]), const Locale('ja'));
    expect(
      resolveAppLocale(null, [const Locale('de'), const Locale('fr', 'CA')]),
      const Locale('fr'),
    );
    expect(resolveAppLocale(null, [const Locale('de')]), const Locale('en'));
  });

  test('every language has every string with the same placeholders', () {
    Map<String, dynamic> arb(String l) =>
        jsonDecode(File('lib/l10n/app_$l.arb').readAsStringSync())
            as Map<String, dynamic>;
    final vi = arb('vi');
    final keys = vi.keys.where((k) => !k.startsWith('@')).toSet();
    final placeholder = RegExp(r'\{(\w+)[,}]');
    for (final l in appLanguageCodes.where((l) => l != 'vi')) {
      final other = arb(l);
      expect(
        other.keys.where((k) => !k.startsWith('@')).toSet(),
        keys,
        reason: l,
      );
      for (final k in keys) {
        Set<String> names(String s) =>
            placeholder.allMatches(s).map((m) => m[1]!).toSet()
              ..removeWhere((n) => n == 'other' || n == 'one');
        expect(
          names(other[k] as String),
          names(vi[k] as String),
          reason: '$l.$k',
        );
      }
    }
  });

  testWidgets('follows an English device', (tester) async {
    usePhoneScreen(tester);
    await tester.pumpWidget(
      ProviderScope(
        overrides: await testOverrides(onboarded: false, language: null),
        child: const LocalGoApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Discover local places'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
  });

  testWidgets('switching language in Profile updates the app and is saved', (
    tester,
  ) async {
    usePhoneScreen(tester);
    await tester.pumpWidget(
      ProviderScope(
        overrides: await testOverrides(),
        child: const LocalGoApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cá nhân'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Ngôn ngữ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('日本語'));
    await tester.pumpAndSettle();
    expect(find.text('言語'), findsOneWidget); // screen title, now Japanese
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('マイページ'), findsWidgets); // tab label
    expect(
      (await SharedPreferences.getInstance()).getString('app.language'),
      'ja',
    );

    // Back to the device language (en-US in tests).
    await tester.tap(find.byTooltip('言語'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('端末の言語'));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);
  });
}
