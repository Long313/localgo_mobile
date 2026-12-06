import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../auth/presentation/sign_in_prompt.dart';

/// Create tab: entry point to write a review.
class CreateScreen extends ConsumerWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCreate)),
      body: me == null
          ? SignInPrompt(
              icon: Icons.rate_review_outlined,
              title: l10n.shareExperience,
              message: l10n.createSignInPrompt,
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xxl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.rate_review_outlined,
                      size: 56,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      l10n.shareExperience,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      me.emailVerified
                          ? l10n.createIntro
                          : l10n.createVerifyPrompt,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    FilledButton.icon(
                      icon: Icon(
                        me.emailVerified ? Icons.edit : Icons.mark_email_unread,
                      ),
                      label: Text(
                        me.emailVerified ? l10n.writeReview : l10n.verifyEmail,
                      ),
                      onPressed: () => context.push(
                        me.emailVerified
                            ? AppRoutes.newReview
                            : AppRoutes.verifyEmail,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
