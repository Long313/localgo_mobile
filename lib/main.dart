import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/ads/ads.dart';
import 'core/storage/token_store.dart';
import 'features/notifications/application/push_messaging.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Decoded images kept in memory (Flutter default: 100 MB).
  PaintingBinding.instance.imageCache.maximumSizeBytes = 64 << 20;
  final (prefs, push, ads) = await (
    SharedPreferences.getInstance(),
    FirebasePushMessaging.initialize(),
    AdsConfig.initialize(),
  ).wait;
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      pushMessagingProvider.overrideWithValue(push),
      adsConfigProvider.overrideWithValue(ads),
    ],
  );
  await container.read(tokenStoreProvider).clearIfFreshInstall(prefs);
  runApp(
    UncontrolledProviderScope(container: container, child: const LocalGoApp()),
  );
}
