import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../application/business_providers.dart';
import '../data/business_models.dart';
import 'widgets/sponsored_label.dart';
import 'widgets/status_chip.dart';

/// "Doanh nghiệp": places I manage + my verification requests.
class BusinessHomeScreen extends ConsumerWidget {
  const BusinessHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final managed = ref.watch(managedPlacesProvider);
    final claims = ref.watch(myClaimsProvider);
    Future<void> refresh() async {
      ref
        ..invalidate(managedPlacesProvider)
        ..invalidate(myClaimsProvider);
      try {
        await Future.wait([
          ref.read(managedPlacesProvider.future),
          ref.read(myClaimsProvider.future),
        ]);
      } catch (_) {
        // Shown by the error state below.
      }
    }

    final Widget body;
    if (managed.hasError && !managed.hasValue) {
      body = ErrorStateView(
        message: friendlyError(managed.error!),
        onRetry: refresh,
      );
    } else if (!managed.hasValue || (!claims.hasValue && !claims.hasError)) {
      body = const _LoadingList();
    } else {
      final places = managed.value!;
      final myClaims = claims.value ?? const <BusinessClaim>[];
      body = RefreshIndicator(
        onRefresh: refresh,
        child: places.isEmpty && myClaims.isEmpty
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: AppSpacing.xxxl),
                  EmptyStateView(
                    icon: Icons.storefront_outlined,
                    title: l10n.bizNoPlaces,
                    message: l10n.bizNoPlacesHint,
                  ),
                ],
              )
            : ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                children: [
                  if (places.isNotEmpty) ...[
                    _SectionTitle(l10n.bizMyPlaces),
                    for (final m in places) _ManagedPlaceTile(item: m),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                  if (claims.hasError)
                    Text(friendlyError(claims.error!))
                  else if (myClaims.isNotEmpty) ...[
                    _SectionTitle(l10n.bizVerificationRequests),
                    for (final c in myClaims) _ClaimTile(claim: c),
                  ],
                ],
              ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.business)),
      body: body,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: Text(text, style: Theme.of(context).textTheme.titleMedium),
  );
}

class _ManagedPlaceTile extends StatelessWidget {
  const _ManagedPlaceTile({required this.item});

  final ManagedPlace item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = item.place;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(AppRoutes.managedPlace(p.id)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppRadius.sm),
                ),
                child: SizedBox.square(
                  dimension: 64,
                  child: AppNetworkImage(
                    url: p.coverImage?.url,
                    cacheWidth: 200,
                    semanticLabel: l10n.photoOf(p.name),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      style: theme.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(p.area, style: theme.textTheme.bodySmall),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (item.status != 'published')
                          Text(
                            l10n.hidden,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.error,
                            ),
                          ),
                        Text(
                          item.unrepliedReviewCount > 0
                              ? l10n.unrepliedReviews(item.unrepliedReviewCount)
                              : l10n.allReviewsAnswered,
                          style: theme.textTheme.bodySmall,
                        ),
                        if (item.sponsoredUntil != null) const SponsoredLabel(),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _ClaimTile extends ConsumerWidget {
  const _ClaimTile({required this.claim});

  final BusinessClaim claim;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    claim.place?.name ?? l10n.placeGone,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                RequestStatusChip(status: claim.status),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.claimSentOn(
                claim.businessName,
                formatDate(claim.createdAt.toLocal()),
              ),
              style: theme.textTheme.bodySmall,
            ),
            if (claim.decisionNote != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.feedbackFromLocalGo(claim.decisionNote!)),
            ],
            if (claim.isPending)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => _cancel(context, ref),
                  child: Text(l10n.withdrawRequest),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.withdrawRequestQ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.no),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.withdrawRequest),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await cancelClaim(ref, claim.id);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

class _LoadingList extends StatelessWidget {
  const _LoadingList();

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(AppSpacing.screenPadding),
    children: const [
      SkeletonBox(width: 160, height: 20),
      SizedBox(height: AppSpacing.md),
      SkeletonBox(height: 88),
      SizedBox(height: AppSpacing.md),
      SkeletonBox(height: 88),
    ],
  );
}
