import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../places/presentation/widgets/place_card.dart';
import '../application/saved_providers.dart';
import '../data/collection_models.dart';
import 'collection_form.dart';

class CollectionDetailScreen extends ConsumerWidget {
  const CollectionDetailScreen({super.key, required this.collectionId});

  final String collectionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(collectionProvider(collectionId));
    final me = ref.watch(currentUserProvider);
    final isOwner = detail.value?.collection.owner.id == me?.id && me != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(detail.value?.collection.name ?? l10n.collections),
        actions: [if (isOwner) _OwnerMenu(detail: detail.value!)],
      ),
      body: detail.when(
        loading: () => const CenteredTravelLoader(),
        error: (e, _) => ErrorStateView(
          message: friendlyError(e),
          onRetry: () => ref.invalidate(collectionProvider(collectionId)),
        ),
        data: (d) => RefreshIndicator(
          onRefresh: () => ref.refresh(collectionProvider(collectionId).future),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            children: [
              if (d.collection.description != null) ...[
                Text(d.collection.description!),
                const SizedBox(height: AppSpacing.sm),
              ],
              Text(
                d.collection.isPublic
                    ? l10n.placeCountPublic(d.collection.placeCount)
                    : l10n.placeCountPrivate(d.collection.placeCount),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.lg),
              if (d.items.isEmpty)
                EmptyStateView(
                  icon: Icons.bookmark_add_outlined,
                  title: l10n.noPlacesShort,
                  message: l10n.collectionEmptyHint,
                ),
              for (final item in d.items) ...[
                PlaceCard(
                  place: item.place,
                  onTap: () =>
                      context.push(AppRoutes.placeDetail(item.place.id)),
                ),
                if (item.note != null)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(
                      '📝 ${item.note!}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                if (isOwner)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      icon: const Icon(Icons.remove_circle_outline, size: 18),
                      label: Text(l10n.removeFromCollection),
                      onPressed: () => _remove(context, ref, item),
                    ),
                  ),
                const SizedBox(height: AppSpacing.md),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    CollectionItem item,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(collectionProvider(collectionId).notifier)
          .removePlace(item.place.id);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

class _OwnerMenu extends ConsumerWidget {
  const _OwnerMenu({required this.detail});

  final CollectionDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = detail.collection;
    final ctl = ref.read(collectionProvider(c.id).notifier);
    return PopupMenuButton<String>(
      tooltip: l10n.collectionOptions,
      onSelected: (a) async {
        final messenger = ScaffoldMessenger.of(context);
        final router = GoRouter.of(context);
        try {
          switch (a) {
            case 'edit':
              final r = await showCollectionForm(
                context,
                name: c.name,
                description: c.description,
                isPublic: c.isPublic,
                editing: true,
              );
              if (r != null) {
                await ctl.edit(
                  name: r.name,
                  description: r.description ?? '',
                  isPublic: r.isPublic,
                );
              }
            case 'delete':
              final ok = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(l10n.deleteCollectionQ),
                  content: Text(l10n.placesStayInApp),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: Text(l10n.cancel),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: Text(l10n.delete),
                    ),
                  ],
                ),
              );
              if (ok == true) {
                await ctl.delete();
                router.pop();
              }
          }
        } catch (e) {
          messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
        PopupMenuItem(value: 'delete', child: Text(l10n.deleteCollection)),
      ],
    );
  }
}
