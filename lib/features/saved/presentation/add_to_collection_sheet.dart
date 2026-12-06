import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/brand.dart';
import '../../../l10n/l10n.dart';
import '../application/saved_providers.dart';
import '../data/saved_repository.dart';
import 'collection_form.dart';

/// Toggle a place in/out of the user's collections, or create a new one.
Future<void> showAddToCollectionSheet(BuildContext context, String placeId) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _Sheet(placeId: placeId),
    );

class _Sheet extends ConsumerStatefulWidget {
  const _Sheet({required this.placeId});

  final String placeId;

  @override
  ConsumerState<_Sheet> createState() => _SheetState();
}

class _SheetState extends ConsumerState<_Sheet> {
  Set<String>? _inside;
  final Set<String> _busy = {};

  @override
  void initState() {
    super.initState();
    ref
        .read(savedRepositoryProvider)
        .collectionsContaining(widget.placeId)
        .then((ids) => mounted ? setState(() => _inside = ids.toSet()) : null)
        .catchError((_) => mounted ? setState(() => _inside = {}) : null);
  }

  Future<void> _toggle(String collectionId) async {
    final messenger = ScaffoldMessenger.of(context);
    final repo = ref.read(savedRepositoryProvider);
    final add = !_inside!.contains(collectionId);
    setState(() => _busy.add(collectionId));
    try {
      add
          ? await repo.addToCollection(collectionId, widget.placeId)
          : await repo.removeFromCollection(collectionId, widget.placeId);
      setState(
        () => add ? _inside!.add(collectionId) : _inside!.remove(collectionId),
      );
      ref.invalidate(myCollectionsProvider);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _busy.remove(collectionId));
    }
  }

  Future<void> _create() async {
    final messenger = ScaffoldMessenger.of(context);
    final r = await showCollectionForm(context);
    if (r == null) return;
    try {
      final repo = ref.read(savedRepositoryProvider);
      final c = await repo.createCollection(
        name: r.name,
        description: r.description,
        isPublic: r.isPublic,
      );
      await repo.addToCollection(c.collection.id, widget.placeId);
      setState(() => _inside!.add(c.collection.id));
      ref.invalidate(myCollectionsProvider);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final collections = ref.watch(myCollectionsProvider);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: Text(
                l10n.saveToCollection,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.add),
              title: Text(l10n.newCollectionAction),
              onTap: _inside == null ? null : _create,
            ),
            const Divider(),
            Flexible(
              child: collections.when(
                data: (list) => _inside == null
                    ? const Padding(
                        padding: EdgeInsets.all(AppSpacing.xl),
                        child: Center(child: TravelLoader(size: 72)),
                      )
                    : list.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        child: Text(
                          l10n.noCollectionsYet,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView(
                        shrinkWrap: true,
                        children: [
                          for (final c in list)
                            CheckboxListTile(
                              value: _inside!.contains(c.id),
                              onChanged: _busy.contains(c.id)
                                  ? null
                                  : (_) => _toggle(c.id),
                              title: Text(c.name),
                              subtitle: Text(
                                c.isPublic
                                    ? l10n.placeCountPublic(c.placeCount)
                                    : l10n.placeCount(c.placeCount),
                              ),
                            ),
                        ],
                      ),
                loading: () => const Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: Center(child: TravelLoader(size: 72)),
                ),
                error: (e, _) => Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Text(friendlyError(e)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
