import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_language.dart';
import '../../../l10n/l10n.dart';

/// Pick the app language, or follow the device. Applies immediately.
class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chosen = ref.watch(appLanguageProvider);
    final ctl = ref.read(appLanguageProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.language)),
      body: RadioGroup<String>(
        groupValue: chosen ?? '',
        onChanged: (v) => ctl.select(v == null || v.isEmpty ? null : v),
        child: ListView(
          children: [
            RadioListTile<String>(value: '', title: Text(l10n.languageSystem)),
            const Divider(),
            for (final code in appLanguageCodes)
              RadioListTile<String>(
                value: code,
                title: Text(appLanguageNames[code]!),
              ),
          ],
        ),
      ),
    );
  }
}
