import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../l10n/l10n.dart';

class CollectionFormResult {
  const CollectionFormResult(this.name, this.description, this.isPublic);
  final String name;
  final String? description;
  final bool isPublic;
}

/// Create / edit a collection.
Future<CollectionFormResult?> showCollectionForm(
  BuildContext context, {
  String? name,
  String? description,
  bool isPublic = false,
  bool editing = false,
}) => showDialog<CollectionFormResult>(
  context: context,
  builder: (_) => _CollectionForm(
    name: name,
    description: description,
    isPublic: isPublic,
    editing: editing,
  ),
);

class _CollectionForm extends StatefulWidget {
  const _CollectionForm({
    this.name,
    this.description,
    required this.isPublic,
    required this.editing,
  });

  final String? name;
  final String? description;
  final bool isPublic;
  final bool editing;

  @override
  State<_CollectionForm> createState() => _CollectionFormState();
}

class _CollectionFormState extends State<_CollectionForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.name);
  late final _desc = TextEditingController(text: widget.description);
  late bool _public = widget.isPublic;

  @override
  void dispose() {
    _name.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.editing ? l10n.editCollection : l10n.newCollection),
      content: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _name,
              autofocus: true,
              maxLength: 80,
              decoration: InputDecoration(labelText: l10n.collectionName),
              validator: (v) =>
                  (v?.trim().isEmpty ?? true) ? l10n.nameRequired : null,
            ),
            const SizedBox(height: AppSpacing.sm),
            TextFormField(
              controller: _desc,
              maxLength: 500,
              maxLines: 2,
              decoration: InputDecoration(labelText: l10n.descriptionOptional),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.public),
              subtitle: Text(l10n.publicHint),
              value: _public,
              onChanged: (v) => setState(() => _public = v),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (!(_form.currentState?.validate() ?? false)) return;
            Navigator.pop(
              context,
              CollectionFormResult(
                _name.text.trim(),
                _desc.text.trim(),
                _public,
              ),
            );
          },
          child: Text(widget.editing ? l10n.save : l10n.navCreate),
        ),
      ],
    );
  }
}
