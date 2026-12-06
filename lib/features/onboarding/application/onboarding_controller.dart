import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/token_store.dart';

/// Whether the user has finished (or skipped) onboarding. Persisted locally.
class OnboardingController extends Notifier<bool> {
  static const _key = 'onboarding.done';

  @override
  bool build() => ref.watch(sharedPreferencesProvider).getBool(_key) ?? false;

  Future<void> complete() async {
    await ref.read(sharedPreferencesProvider).setBool(_key, true);
    state = true;
  }
}

final onboardingDoneProvider = NotifierProvider<OnboardingController, bool>(
  OnboardingController.new,
);
