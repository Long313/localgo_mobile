import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/l10n/app_language.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/application/auth_controller.dart';
import '../features/notifications/application/notifications_providers.dart';
import '../features/notifications/application/push_messaging.dart';
import '../features/notifications/data/notification_models.dart';
import '../features/reviews/application/reviews_providers.dart';
import '../l10n/l10n.dart';
import 'router/app_router.dart';

class LocalGoApp extends ConsumerStatefulWidget {
  const LocalGoApp({super.key});

  @override
  ConsumerState<LocalGoApp> createState() => _LocalGoAppState();
}

class _LocalGoAppState extends ConsumerState<LocalGoApp>
    with WidgetsBindingObserver {
  StreamSubscription<Map<String, String>>? _opened;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Tapping a push opens what it is about.
    _opened = ref.read(pushMessagingProvider).opened.listen((data) {
      ref.invalidate(unreadCountProvider);
      final route = AppNotification.routeFor(
        type: data['type'] ?? '',
        reviewId: data['reviewId'],
        placeId: data['placeId'],
        actorId: data['actorId'],
      );
      if (route != null && ref.read(currentUserProvider) != null) {
        unawaited(ref.read(appRouterProvider).push(route));
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_opened?.cancel());
    super.dispose();
  }

  /// Device language changed while following the device.
  @override
  void didChangeLocales(List<Locale>? locales) => setState(() {});

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(unreadCountProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Keeps this device registered for push while signed in.
    ref.watch(pushRegistrationProvider);
    // Cached reviews carry the previous user's liked / saved flags.
    ref.listen(currentUserProvider.select((me) => me?.id), (_, _) {
      ref.invalidate(feedProvider);
    });
    final locale = resolveAppLocale(
      ref.watch(appLanguageProvider),
      WidgetsBinding.instance.platformDispatcher.locales,
    );
    // Global strings for code without a BuildContext (errors, formatters).
    setL10nLocale(locale);
    return MaterialApp.router(
      title: 'LocalGo',
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      // Rebuild every screen (including cached pages) when the language
      // changes, so strings read through `l10n` refresh too.
      builder: (context, child) =>
          KeyedSubtree(key: ValueKey(locale.languageCode), child: child!),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      // Dark theme is prepared but not yet QA'd across screens.
      themeMode: ThemeMode.light,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
