import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/utils/validators.dart';
import '../../../l10n/l10n.dart';
import '../application/auth_controller.dart';
import '../data/auth_repository.dart';
import 'auth_form_scaffold.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen>
    with SubmitState<VerifyEmailScreen> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await submit(
      _form,
      () => ref
          .read(authControllerProvider.notifier)
          .verifyEmail(_code.text.trim()),
    );
    if (ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.emailVerified)));
      context.go(AppRoutes.profile);
    }
  }

  Future<void> _resend() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(authRepositoryProvider).resendVerification();
      messenger.showSnackBar(SnackBar(content: Text(l10n.newCodeSent)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = ref.watch(currentUserProvider)?.email ?? l10n.yourEmail;
    return AuthFormScaffold(
      title: l10n.verifyEmail,
      subtitle: l10n.enterCodeSentTo(email),
      formKey: _form,
      busy: busy,
      error: error,
      submitLabel: l10n.verify,
      onSubmit: _submit,
      fields: [
        TextFormField(
          controller: _code,
          decoration: InputDecoration(labelText: l10n.verificationCode),
          keyboardType: TextInputType.number,
          maxLength: 6,
          autofillHints: const [AutofillHints.oneTimeCode],
          onFieldSubmitted: (_) => _submit(),
          validator: Validators.code,
        ),
      ],
      footer: [
        TextButton(onPressed: _resend, child: Text(l10n.resendCode)),
        TextButton(
          onPressed: () => context.go(AppRoutes.explore),
          child: Text(l10n.later),
        ),
      ],
    );
  }
}
