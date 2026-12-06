import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';

/// Permanently deletes the account. Password accounts confirm with their
/// password (checked by the server); Google / Apple accounts retype their email.
class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  final _form = GlobalKey<FormState>();
  final _confirm = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _delete(bool hasPassword) async {
    if (!(_form.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .deleteAccount(password: hasPassword ? _confirm.text : null);
      messenger.showSnackBar(SnackBar(content: Text(l10n.accountDeleted)));
      // `go` (not pop) resets the Profile tab's stack, which still holds this screen.
      router.go(AppRoutes.profile);
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(currentUserProvider);
    if (me == null) return const Scaffold();
    final theme = Theme.of(context);
    final danger = theme.colorScheme.error;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.deleteAccount)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            Icon(Icons.warning_amber_rounded, size: 48, color: danger),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.deleteAccountWarning(me.email),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.deleteAccountWhat),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.deleteAccountPlacesKept,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.xl),
            if (me.hasPassword)
              TextFormField(
                controller: _confirm,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: l10n.password,
                  helperText: l10n.enterPasswordToConfirm,
                ),
                autofillHints: const [AutofillHints.password],
                validator: (v) =>
                    (v ?? '').isEmpty ? l10n.valPasswordRequired : null,
              )
            else
              TextFormField(
                controller: _confirm,
                decoration: InputDecoration(
                  labelText: 'Email',
                  helperText: l10n.typeEmailToConfirm(me.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    (v ?? '').trim().toLowerCase() == me.email.toLowerCase()
                    ? null
                    : l10n.emailMismatch,
              ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.md),
              Text(_error!, style: TextStyle(color: danger)),
            ],
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: danger,
                foregroundColor: theme.colorScheme.onError,
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: _busy ? null : () => _delete(me.hasPassword),
              child: _busy
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.deleteForever),
            ),
          ],
        ),
      ),
    );
  }
}
