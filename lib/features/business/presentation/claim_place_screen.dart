import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../l10n/l10n.dart';
import '../application/business_providers.dart';
import '../data/business_models.dart';

/// Request to become the verified manager of a place. An admin verifies by
/// calling the business phone; the result appears in "Doanh nghiệp".
class ClaimPlaceScreen extends ConsumerStatefulWidget {
  const ClaimPlaceScreen({
    super.key,
    required this.placeId,
    required this.placeName,
  });

  final String placeId;
  final String placeName;

  @override
  ConsumerState<ClaimPlaceScreen> createState() => _ClaimPlaceScreenState();
}

class _ClaimPlaceScreenState extends ConsumerState<ClaimPlaceScreen> {
  final _form = GlobalKey<FormState>();
  late final _business = TextEditingController(text: widget.placeName);
  final _position = TextEditingController();
  final _phone = TextEditingController();
  final _note = TextEditingController();
  bool _submitting = false;

  static final _phonePattern = RegExp(r'^\+?[0-9 ().-]{6,30}$');

  @override
  void dispose() {
    _business.dispose();
    _position.dispose();
    _phone.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _submitting = true);
    try {
      await submitClaim(
        ref,
        ClaimDraft(
          placeId: widget.placeId,
          businessName: _business.text.trim(),
          position: _position.text.trim(),
          contactPhone: _phone.text.trim(),
          note: _note.text.trim(),
        ),
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.claimSent)));
      // Pushed screen: leave explicitly (redirects don't re-run for pushes).
      unawaited(router.pushReplacement(AppRoutes.business));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.claimTitle)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            Text(widget.placeName, style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.claimExplainer, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.xl),
            TextFormField(
              controller: _business,
              decoration: InputDecoration(labelText: l10n.businessName),
              textInputAction: TextInputAction.next,
              maxLength: 150,
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.length < 2) return l10n.minTwoChars;
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            TextFormField(
              controller: _position,
              decoration: InputDecoration(
                labelText: l10n.yourRole,
                hintText: l10n.yourRoleHint,
              ),
              textInputAction: TextInputAction.next,
              maxLength: 100,
              validator: (v) =>
                  (v?.trim().length ?? 0) < 2 ? l10n.minTwoChars : null,
            ),
            const SizedBox(height: AppSpacing.sm),
            TextFormField(
              controller: _phone,
              decoration: InputDecoration(
                labelText: l10n.businessPhone,
                helperText: l10n.businessPhoneHint,
              ),
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              validator: (v) {
                final empty = Validators.required(v, l10n.phone);
                if (empty != null) return empty;
                return _phonePattern.hasMatch(v!.trim())
                    ? null
                    : l10n.phoneInvalid;
              },
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _note,
              decoration: InputDecoration(
                labelText: l10n.noteOptional,
                hintText: l10n.claimNoteHint,
              ),
              maxLines: 3,
              maxLength: 1000,
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.sendVerificationRequest),
            ),
          ],
        ),
      ),
    );
  }
}
