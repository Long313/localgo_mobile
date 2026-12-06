import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../l10n/l10n.dart';
import '../data/auth_repository.dart';
import 'auth_form_scaffold.dart';

/// Step 1: request a reset code by email.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen>
    with SubmitState<ForgotPasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _email.text.trim();
    final ok = await submit(
      _form,
      () => ref.read(authRepositoryProvider).forgotPassword(email),
    );
    if (ok && mounted) {
      context.pushReplacement(
        Uri(
          path: AppRoutes.resetPassword,
          queryParameters: {'email': email},
        ).toString(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthFormScaffold(
      title: l10n.forgotPassword,
      subtitle: l10n.forgotPasswordHint,
      formKey: _form,
      busy: busy,
      error: error,
      submitLabel: l10n.sendCode,
      onSubmit: _submit,
      fields: [
        TextFormField(
          controller: _email,
          decoration: const InputDecoration(labelText: 'Email'),
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          onFieldSubmitted: (_) => _submit(),
          validator: Validators.email,
        ),
      ],
    );
  }
}

/// Step 2: enter the emailed code and a new password.
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen>
    with SubmitState<ResetPasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await submit(
      _form,
      () => ref
          .read(authRepositoryProvider)
          .resetPassword(
            email: widget.email,
            code: _code.text.trim(),
            newPassword: _password.text,
          ),
    );
    if (ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.passwordChanged)));
      context.pushReplacement(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthFormScaffold(
      title: l10n.resetPassword,
      subtitle: l10n.resetCodeSent(widget.email),
      formKey: _form,
      busy: busy,
      error: error,
      submitLabel: l10n.changePassword,
      onSubmit: _submit,
      fields: [
        TextFormField(
          controller: _code,
          decoration: InputDecoration(labelText: l10n.verificationCode),
          keyboardType: TextInputType.number,
          maxLength: 6,
          autofillHints: const [AutofillHints.oneTimeCode],
          validator: Validators.code,
        ),
        TextFormField(
          controller: _password,
          obscureText: true,
          decoration: InputDecoration(
            labelText: l10n.newPassword,
            helperText: l10n.valPasswordRule,
          ),
          autofillHints: const [AutofillHints.newPassword],
          onFieldSubmitted: (_) => _submit(),
          validator: Validators.password,
        ),
      ],
    );
  }
}
