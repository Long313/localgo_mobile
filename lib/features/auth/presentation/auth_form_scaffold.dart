import 'package:flutter/material.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/brand.dart';
import '../../../l10n/l10n.dart';

/// Shared layout for auth forms: title, subtitle, fields, primary button with
/// a busy state, and an inline error message.
class AuthFormScaffold extends StatelessWidget {
  const AuthFormScaffold({
    super.key,
    required this.title,
    this.subtitle,
    required this.formKey,
    required this.fields,
    required this.submitLabel,
    required this.onSubmit,
    required this.busy,
    this.error,
    this.footer = const [],
  });

  final String title;
  final String? subtitle;
  final GlobalKey<FormState> formKey;
  final List<Widget> fields;
  final String submitLabel;
  final VoidCallback onSubmit;
  final bool busy;
  final Object? error;
  final List<Widget> footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: LocalGoLogo(size: 56),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(title, style: theme.textTheme.headlineSmall),
              if (subtitle != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              for (final field in fields) ...[
                field,
                const SizedBox(height: AppSpacing.lg),
              ],
              if (error != null) ...[
                Text(
                  friendlyError(error!),
                  style: TextStyle(color: theme.colorScheme.error),
                  semanticsLabel: l10n.errorPrefix(friendlyError(error!)),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
              FilledButton(
                onPressed: busy ? null : onSubmit,
                child: busy
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(submitLabel),
              ),
              const SizedBox(height: AppSpacing.md),
              ...footer,
            ],
          ),
        ),
      ),
    );
  }
}

/// Runs [action] while toggling a busy flag and capturing the error.
mixin SubmitState<T extends StatefulWidget> on State<T> {
  bool busy = false;
  Object? error;

  Future<bool> submit(
    GlobalKey<FormState> formKey,
    Future<void> Function() action,
  ) async {
    if (!(formKey.currentState?.validate() ?? false)) return false;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await action();
      return true;
    } catch (e) {
      if (mounted) setState(() => error = e);
      return false;
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }
}
