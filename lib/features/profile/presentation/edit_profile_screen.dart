import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/network/media_repository.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/avatar.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../data/profile_repository.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final _me = ref.read(currentUserProvider)!;
  late final _name = TextEditingController(text: _me.profile.displayName);
  late final _bio = TextEditingController(text: _me.profile.bio ?? '');
  late final _city = TextEditingController(text: _me.profile.homeCity ?? '');
  bool _saving = false;
  bool _uploading = false;

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    _city.dispose();
    super.dispose();
  }

  Future<void> _changeAvatar() async {
    final messenger = ScaffoldMessenger.of(context);
    if (!_me.emailVerified) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errEmailNotVerified)));
      return;
    }
    // Asks for photo access only now, when the user chose to change avatar.
    // Resizing + JPEG re-encode also drops most of the original file's bulk.
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (picked == null) return;
    setState(() => _uploading = true);
    try {
      final media = await ref
          .read(mediaRepositoryProvider)
          .uploadImage(picked.path, picked.name);
      final me = await ref.read(profileRepositoryProvider).updateProfile({
        'avatarMediaId': media.id,
      });
      ref.read(authControllerProvider.notifier).setMe(me);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _save() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _saving = true);
    try {
      final me = await ref.read(profileRepositoryProvider).updateProfile({
        'displayName': _name.text.trim(),
        'bio': _bio.text.trim(),
        'homeCity': _city.text.trim(),
      });
      router.pop();
      ref.read(authControllerProvider.notifier).setMe(me);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(currentUserProvider) ?? _me;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editProfile),
        actions: [
          TextButton(onPressed: _saving ? null : _save, child: Text(l10n.save)),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          children: [
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Avatar(
                    media: me.profile.avatar,
                    name: me.profile.displayName,
                    size: 96,
                  ),
                  if (_uploading) const CircularProgressIndicator(),
                ],
              ),
            ),
            Center(
              child: TextButton(
                onPressed: _uploading ? null : _changeAvatar,
                child: Text(l10n.changeAvatar),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _name,
              decoration: InputDecoration(labelText: l10n.displayName),
              validator: Validators.displayName,
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _city,
              decoration: InputDecoration(labelText: l10n.city),
              validator: (v) =>
                  (v?.length ?? 0) > 100 ? l10n.max100Chars : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _bio,
              decoration: InputDecoration(labelText: l10n.about),
              maxLines: 4,
              maxLength: 500,
            ),
          ],
        ),
      ),
    );
  }
}
