import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../l10n/l10n.dart';
import '../application/auth_controller.dart';
import 'auth_form_scaffold.dart';
import 'social_sign_in_buttons.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SubmitState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await submit(
      _form,
      () => ref
          .read(authControllerProvider.notifier)
          .login(_email.text.trim(), _password.text),
    );
    // Navigate explicitly: router redirects don't re-evaluate pushed routes.
    if (ok && mounted) context.go(afterSignInRoute(ref));
  }

  @override
  Widget build(BuildContext context) {
    return AuthFormScaffold(
      title: l10n.signIn,
      subtitle: l10n.welcomeBack,
      formKey: _form,
      busy: busy,
      error: error,
      submitLabel: l10n.signIn,
      onSubmit: _submit,
      fields: [
        TextFormField(
          controller: _email,
          decoration: const InputDecoration(labelText: 'Email'),
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          textInputAction: TextInputAction.next,
          validator: Validators.email,
        ),
        TextFormField(
          controller: _password,
          obscureText: _obscure,
          decoration: InputDecoration(
            labelText: l10n.password,
            suffixIcon: IconButton(
              tooltip: _obscure ? l10n.showPassword : l10n.hidePassword,
              icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          autofillHints: const [AutofillHints.password],
          onFieldSubmitted: (_) => _submit(),
          validator: (v) => Validators.required(v, l10n.password),
        ),
      ],
      footer: [
        const SocialSignInButtons(),
        TextButton(
          onPressed: () => context.push(AppRoutes.forgotPassword),
          child: Text(l10n.forgotPasswordQ),
        ),
        TextButton(
          onPressed: () => context.pushReplacement(AppRoutes.register),
          child: Text(l10n.noAccountRegister),
        ),
      ],
    );
  }
}
