import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/avatar.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../auth/data/me.dart';
import '../../auth/presentation/sign_in_prompt.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navProfile),
        actions: [
          IconButton(
            tooltip: l10n.language,
            icon: const Icon(Icons.translate),
            onPressed: () => context.push(AppRoutes.language),
          ),
          if (me != null)
            IconButton(
              tooltip: l10n.editProfile,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(AppRoutes.editProfile),
            ),
        ],
      ),
      body: me == null
          ? SignInPrompt(
              icon: Icons.person_outline,
              title: l10n.account,
              message: l10n.profileSignInPrompt,
            )
          : _SignedIn(me: me),
    );
  }
}

class _SignedIn extends ConsumerWidget {
  const _SignedIn({required this.me});

  final Me me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final p = me.profile;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      children: [
        Center(
          child: Avatar(media: p.avatar, name: p.displayName, size: 96),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          p.displayName,
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        if (p.homeCity != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.place_outlined,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(p.homeCity!, style: theme.textTheme.bodySmall),
            ],
          ),
        ],
        if (p.bio != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(p.bio!, textAlign: TextAlign.center),
        ],
        const SizedBox(height: AppSpacing.xl),
        if (!me.emailVerified)
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: ListTile(
              leading: const Icon(Icons.mark_email_unread_outlined),
              title: Text(l10n.emailNotVerified),
              subtitle: Text(l10n.verifyToContribute),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRoutes.verifyEmail),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        ListTile(
          leading: const Icon(Icons.badge_outlined),
          title: Text(l10n.publicProfile),
          subtitle: Text(l10n.publicProfileSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.userProfile(me.id)),
        ),
        ListTile(
          leading: const Icon(Icons.storefront_outlined),
          title: Text(l10n.business),
          subtitle: Text(l10n.businessSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.business),
        ),
        ListTile(
          leading: const Icon(Icons.alternate_email),
          title: Text(me.email),
          subtitle: Text(l10n.emailOnlyYou),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.delete_forever_outlined),
          title: Text(l10n.deleteAccount),
          onTap: () => context.push(AppRoutes.deleteAccount),
        ),
        ListTile(
          leading: Icon(Icons.logout, color: theme.colorScheme.error),
          title: Text(
            l10n.signOut,
            style: TextStyle(color: theme.colorScheme.error),
          ),
          onTap: () => ref.read(authControllerProvider.notifier).logout(),
        ),
      ],
    );
  }
}
