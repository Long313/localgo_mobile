import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/location/location_service.dart';
import '../../../core/map/app_map.dart';
import '../../../core/map/geo.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/star_rating.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_controller.dart';
import '../../reviews/application/reviews_providers.dart';
import '../../reviews/presentation/widgets/review_card.dart';
import '../../reviews/presentation/widgets/tag_chips.dart';
import '../../saved/application/saved_providers.dart';
import '../../saved/presentation/add_to_collection_sheet.dart';
import '../../trips/presentation/add_to_trip_sheet.dart';
import '../application/places_providers.dart';
import '../data/place_models.dart';
import 'widgets/category_icon.dart';
import 'widgets/place_card.dart';

class PlaceDetailScreen extends ConsumerWidget {
  const PlaceDetailScreen({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(placeDetailProvider(placeId));
    return Scaffold(
      body: detail.when(
        data: (place) => RefreshIndicator(
          onRefresh: () => ref.refresh(placeDetailProvider(placeId).future),
          child: _Content(place: place),
        ),
        loading: () => const _LoadingView(),
        error: (e, _) => Scaffold(
          appBar: AppBar(),
          body: ErrorStateView(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(placeDetailProvider(placeId)),
          ),
        ),
      ),
    );
  }
}

/// Bookmark toggle. Guests are sent to sign in.
class _SaveButton extends ConsumerStatefulWidget {
  const _SaveButton({required this.place});

  final PlaceDetail place;

  @override
  ConsumerState<_SaveButton> createState() => _SaveButtonState();
}

class _SaveButtonState extends ConsumerState<_SaveButton> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final saved = widget.place.savedByMe;
    if (widget.place.status != 'published') return const SizedBox.shrink();
    return IconButton.filledTonal(
      tooltip: saved ? l10n.unsave : l10n.savePlace,
      icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
      onPressed: _busy
          ? null
          : () async {
              if (ref.read(currentUserProvider) == null) {
                await context.push(AppRoutes.login);
                return;
              }
              final messenger = ScaffoldMessenger.of(context);
              setState(() => _busy = true);
              try {
                await setPlaceSaved(ref, widget.place.summary.id, !saved);
                messenger
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(saved ? l10n.unsaved : l10n.placeSaved),
                    ),
                  );
              } catch (e) {
                messenger.showSnackBar(
                  SnackBar(content: Text(friendlyError(e))),
                );
              } finally {
                if (mounted) setState(() => _busy = false);
              }
            },
    );
  }
}

class _PlanActions extends ConsumerWidget {
  const _PlanActions({required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<void> guarded(Future<void> Function() open) async {
      if (ref.read(currentUserProvider) == null) {
        await context.push(AppRoutes.login);
        return;
      }
      await open();
    }

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.collections_bookmark_outlined, size: 18),
            label: Text(l10n.collections, overflow: TextOverflow.ellipsis),
            onPressed: () =>
                guarded(() => showAddToCollectionSheet(context, placeId)),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.luggage_outlined, size: 18),
            label: Text(l10n.addToTrip, overflow: TextOverflow.ellipsis),
            onPressed: () =>
                guarded(() => showAddToTripSheet(context, placeId)),
          ),
        ),
      ],
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.place});

  final PlaceDetail place;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = place.summary;
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 280,
          actions: [_SaveButton(place: place)],
          flexibleSpace: FlexibleSpaceBar(background: _Gallery(place: place)),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          sliver: SliverList.list(
            children: [
              if (place.status != 'published') _StatusBanner(place.status),
              Text(s.name, style: theme.textTheme.headlineSmall),
              if (place.isVerifiedBusiness) ...[
                const SizedBox(height: AppSpacing.xs),
                const _VerifiedBusinessBadge(),
              ],
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(
                    categoryIcon(s.category.icon),
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(s.category.name, style: theme.textTheme.bodyMedium),
                  if (s.priceLevel != null) ...[
                    const Text('  ·  '),
                    Text(priceLabel(s.priceLevel!)),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              _RatingSummary(place: s),
              if (place.status == 'published') ...[
                const SizedBox(height: AppSpacing.md),
                _PlanActions(placeId: s.id),
              ],
              if (place.tags.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                TagChips(tags: place.tags, showCounts: true),
              ],
              const SizedBox(height: AppSpacing.lg),
              _InfoRow(
                icon: Icons.place_outlined,
                text: [s.address, s.area].join(', '),
              ),
              if (place.phone != null)
                _InfoRow(
                  icon: Icons.phone_outlined,
                  text: place.phone!,
                  onTap: () => _open(
                    context,
                    Uri(
                      scheme: 'tel',
                      path: place.phone!.replaceAll(RegExp(r'[^\d+]'), ''),
                    ),
                  ),
                ),
              if (place.website != null)
                _InfoRow(
                  icon: Icons.language,
                  text: place.website!,
                  onTap: () => _open(context, Uri.parse(place.website!)),
                ),
              const SizedBox(height: AppSpacing.md),
              _LocationSection(place: s),
              if (place.hours.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.lg),
                Text(l10n.openingHours, style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.sm),
                _HoursTable(hours: place.hours),
              ],
              if (place.description != null) ...[
                const SizedBox(height: AppSpacing.xl),
                Text(l10n.about, style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.sm),
                Text(place.description!, style: theme.textTheme.bodyMedium),
              ],
              if (place.status == 'published') ...[
                const SizedBox(height: AppSpacing.xl),
                _ReviewsSection(place: s, canWrite: !place.managedByMe),
              ],
              _BusinessEntry(place: place),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _open(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.linkOpenFailed)));
    }
  }
}

class _VerifiedBusinessBadge extends StatelessWidget {
  const _VerifiedBusinessBadge();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(Icons.verified, size: 16, color: theme.colorScheme.primary),
        const SizedBox(width: AppSpacing.xs),
        Text(
          l10n.verifiedBusiness,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

/// Managers: shortcut to the business dashboard. Unclaimed published
/// places: "Bạn là chủ địa điểm này?" → claim form (sign-in required).
class _BusinessEntry extends ConsumerWidget {
  const _BusinessEntry({required this.place});

  final PlaceDetail place;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = place.summary;
    if (place.managedByMe) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpacing.xl),
        child: FilledButton.tonalIcon(
          icon: const Icon(Icons.storefront_outlined),
          label: Text(l10n.managePlace),
          onPressed: () => context.push(AppRoutes.managedPlace(s.id)),
        ),
      );
    }
    if (place.isVerifiedBusiness || place.status != 'published') {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: TextButton.icon(
        icon: const Icon(Icons.storefront_outlined),
        label: Text(l10n.areYouOwner),
        onPressed: () async {
          final router = GoRouter.of(context);
          final me = ref.read(currentUserProvider);
          if (me == null) {
            await router.push(AppRoutes.login);
            return;
          }
          if (!me.emailVerified) {
            await router.push(AppRoutes.verifyEmail);
            return;
          }
          await router.push(AppRoutes.claimPlace(s.id, s.name));
        },
      ),
    );
  }
}

class _Gallery extends StatefulWidget {
  const _Gallery({required this.place});

  final PlaceDetail place;

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.place.images;
    if (images.isEmpty) {
      return const AppNetworkImage(url: null);
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          itemCount: images.length,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (_, i) => AppNetworkImage(
            url: images[i].url,
            semanticLabel: l10n.photoNofM(
              i + 1,
              images.length,
              widget.place.summary.name,
            ),
          ),
        ),
        if (images.length > 1)
          Positioned(
            right: AppSpacing.md,
            bottom: AppSpacing.md,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: Colors.black54,
                borderRadius: AppRadius.chip,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs,
                ),
                child: Text(
                  '${_index + 1}/${images.length}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner(this.status);

  final String status;

  @override
  Widget build(BuildContext context) {
    final text = switch (status) {
      'pending' => l10n.placePendingNotice,
      'rejected' => l10n.placeRejectedNotice,
      _ => l10n.placeHiddenNotice,
    };
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
      ),
      child: Text(text),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, this.onTap});

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                text,
                style: onTap == null
                    ? theme.textTheme.bodyMedium
                    : theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List<String> get _dayNames => [
  l10n.monday,
  l10n.tuesday,
  l10n.wednesday,
  l10n.thursday,
  l10n.friday,
  l10n.saturday,
  l10n.sunday,
];

/// Lists opening intervals per weekday; today's row is emphasised.
/// Times are the place's local time as entered.
class _HoursTable extends StatelessWidget {
  const _HoursTable({required this.hours});

  final List<OpeningHours> hours;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = DateTime.now().weekday; // 1 = Monday, matches backend
    return Column(
      children: [
        for (var day = 1; day <= 7; day++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
            child: DefaultTextStyle.merge(
              style: day == today
                  ? const TextStyle(fontWeight: FontWeight.w600)
                  : null,
              child: Row(
                children: [
                  SizedBox(width: 96, child: Text(_dayNames[day - 1])),
                  Expanded(
                    child: Text(
                      _intervals(day),
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  String _intervals(int day) {
    final slots = hours.where((h) => h.dayOfWeek == day).toList();
    if (slots.isEmpty) return l10n.closed;
    return slots.map((h) => '${h.opensAt} – ${h.closesAt}').join(', ');
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          expandedHeight: 280,
          flexibleSpace: FlexibleSpaceBar(
            background: SkeletonBox(borderRadius: BorderRadius.zero),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          sliver: SliverList.list(
            children: const [
              SkeletonBox(width: 220, height: 24),
              SizedBox(height: AppSpacing.md),
              SkeletonBox(width: 140, height: 16),
              SizedBox(height: AppSpacing.xl),
              SkeletonBox(height: 14),
              SizedBox(height: AppSpacing.sm),
              SkeletonBox(height: 14),
            ],
          ),
        ),
      ],
    );
  }
}

class _RatingSummary extends StatelessWidget {
  const _RatingSummary({required this.place});

  final PlaceSummary place;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (place.reviewCount == 0) {
      return Text(l10n.noRatingsYet, style: theme.textTheme.bodySmall);
    }
    return Row(
      children: [
        Text(
          place.ratingAvg.toStringAsFixed(1),
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(width: AppSpacing.sm),
        StarRating(value: place.ratingAvg, size: 20),
        const SizedBox(width: AppSpacing.sm),
        Text('(${place.reviewCount} review)', style: theme.textTheme.bodySmall),
      ],
    );
  }
}

/// Latest reviews + "write a review" + "see all".
class _ReviewsSection extends ConsumerWidget {
  const _ReviewsSection({required this.place, this.canWrite = true});

  final PlaceSummary place;

  /// False for the place's own managers (they can't review it).
  final bool canWrite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final preview = ref.watch(placeReviewPreviewProvider(place.id));
    final me = ref.watch(currentUserProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text('Review', style: theme.textTheme.titleMedium)),
            if (place.reviewCount > 0)
              TextButton(
                onPressed: () =>
                    context.push(AppRoutes.placeReviews(place.id, place.name)),
                child: Text(l10n.seeAllCount(place.reviewCount)),
              ),
          ],
        ),
        if (canWrite)
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
            ),
            icon: const Icon(Icons.rate_review_outlined),
            label: Text(l10n.writeReview),
            onPressed: () async {
              final router = GoRouter.of(context);
              if (me == null) {
                await router.push(AppRoutes.login);
                return;
              }
              if (!me.emailVerified) {
                await router.push(AppRoutes.verifyEmail);
                return;
              }
              await router.push(AppRoutes.newReviewFor(place.id, place.name));
            },
          ),
        const SizedBox(height: AppSpacing.md),
        preview.when(
          data: (reviews) => reviews.isEmpty
              ? Text(l10n.noReviewsBeFirst, style: theme.textTheme.bodySmall)
              : Column(
                  children: [
                    for (final r in reviews)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: ReviewCard(review: r, showPlace: false),
                      ),
                  ],
                ),
          loading: () => const ReviewCardSkeleton(),
          error: (e, _) => Text(friendlyError(e)),
        ),
      ],
    );
  }
}

/// Small static map, distance (only if the user was already located — never
/// prompts here) and "Directions" in the device's maps app.
class _LocationSection extends ConsumerWidget {
  const _LocationSection({required this.place});

  final PlaceSummary place;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final point = GeoPoint(place.latitude, place.longitude);
    final me = ref.watch(userLocationProvider);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
          child: SizedBox(
            height: 160,
            child: ref.watch(appMapBuilderProvider)(
              AppMapConfig(
                initialCenter: point,
                initialZoom: 15,
                interactive: false,
                userLocation: me,
                markerIcon: categoryIcon,
                markers: [
                  AppMapMarker(
                    id: place.id,
                    point: point,
                    label: place.name,
                    iconKey: place.category.icon,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            if (me != null)
              Expanded(
                child: Text(
                  l10n.distanceFromYou(
                    formatDistance(distanceMeters(me, point)),
                  ),
                  style: theme.textTheme.bodyMedium,
                ),
              )
            else
              const Spacer(),
            TextButton.icon(
              icon: const Icon(Icons.directions_outlined),
              label: Text(l10n.directions),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                final ok = await launchUrl(
                  Uri.parse(
                    'https://www.google.com/maps/dir/?api=1&destination=${place.latitude},${place.longitude}',
                  ),
                  mode: LaunchMode.externalApplication,
                );
                if (!ok) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n.mapsOpenFailed)),
                  );
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}
