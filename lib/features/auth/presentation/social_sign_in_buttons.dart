import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/l10n.dart';
import '../application/auth_controller.dart';
import '../data/social_sign_in.dart';
import 'google_logo.dart';

/// "Tiếp tục với Google / Apple". Hidden when no provider is configured.
class SocialSignInButtons extends ConsumerStatefulWidget {
  const SocialSignInButtons({super.key});

  @override
  ConsumerState<SocialSignInButtons> createState() =>
      _SocialSignInButtonsState();
}

class _SocialSignInButtonsState extends ConsumerState<SocialSignInButtons> {
  bool _busy = false;

  Future<void> _run(Future<SocialCredential?> Function() obtain) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final credential = await obtain();
      if (credential == null) return; // cancelled
      await ref.read(authControllerProvider.notifier).socialLogin(credential);
      // Navigate explicitly: router redirects don't re-evaluate pushed routes.
      if (mounted) context.go(afterSignInRoute(ref));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final social = ref.watch(socialSignInProvider);
    if (!social.googleEnabled && !social.appleEnabled) {
      return const SizedBox.shrink();
    }
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(l10n.or, style: theme.textTheme.bodySmall),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        if (social.googleEnabled)
          // Google branding: white button, grey outline, four-colour "G".
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1F1F1F),
              side: const BorderSide(color: Color(0xFF747775)),
              textStyle: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            icon: const GoogleLogo(),
            label: Text(l10n.continueWithGoogle),
            onPressed: _busy ? null : () => _run(social.google),
          ),
        if (social.googleEnabled && social.appleEnabled)
          const SizedBox(height: AppSpacing.sm),
        if (social.appleEnabled)
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              backgroundColor: theme.colorScheme.onSurface,
              foregroundColor: theme.colorScheme.surface,
            ),
            icon: const Icon(Icons.apple),
            label: Text(l10n.continueWithApple),
            onPressed: _busy ? null : () => _run(social.apple),
          ),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}
