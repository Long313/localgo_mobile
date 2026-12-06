import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../l10n/l10n.dart';
import '../application/auth_controller.dart';
import 'auth_form_scaffold.dart';
import 'social_sign_in_buttons.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen>
    with SubmitState<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await submit(
      _form,
      () => ref
          .read(authControllerProvider.notifier)
          .register(_email.text.trim(), _password.text, _name.text.trim()),
    );
    if (ok && mounted) context.go(afterSignInRoute(ref));
  }

  @override
  Widget build(BuildContext context) {
    return AuthFormScaffold(
      title: l10n.createAccount,
      subtitle: l10n.registerSubtitle,
      formKey: _form,
      busy: busy,
      error: error,
      submitLabel: l10n.register,
      onSubmit: _submit,
      fields: [
        TextFormField(
          controller: _name,
          decoration: InputDecoration(labelText: l10n.displayName),
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.name],
          textInputAction: TextInputAction.next,
          validator: Validators.displayName,
        ),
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
          obscureText: true,
          decoration: InputDecoration(
            labelText: l10n.password,
            helperText: l10n.valPasswordRule,
          ),
          autofillHints: const [AutofillHints.newPassword],
          onFieldSubmitted: (_) => _submit(),
          validator: Validators.password,
        ),
      ],
      footer: [
        const SocialSignInButtons(),
        TextButton(
          onPressed: () => context.pushReplacement(AppRoutes.login),
          child: Text(l10n.haveAccountSignIn),
        ),
      ],
    );
  }
}
