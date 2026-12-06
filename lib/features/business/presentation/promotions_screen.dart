import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/error_messages.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/url_opener.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/l10n.dart';
import '../application/business_providers.dart';
import '../data/business_models.dart';
import 'widgets/sponsored_label.dart';
import 'widgets/status_chip.dart';

/// Sponsored placement campaigns of a managed place. Approved campaigns are
/// paid through PayOS: the checkout page opens outside the app and the status
/// is re-checked when the user comes back.
class PromotionsScreen extends ConsumerStatefulWidget {
  const PromotionsScreen({super.key, required this.placeId});

  final String placeId;

  /// How far ahead a campaign may start (mirrors the backend rule).
  static const maxLeadDays = 60;

  @override
  ConsumerState<PromotionsScreen> createState() => _PromotionsScreenState();
}

class _PromotionsScreenState extends ConsumerState<PromotionsScreen>
    with WidgetsBindingObserver {
  /// Campaign whose checkout page was opened, checked again on resume.
  String? _paying;

  String get placeId => widget.placeId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final id = _paying;
    if (state == AppLifecycleState.resumed && id != null) {
      _paying = null;
      _check(id, quiet: true);
    }
  }

  Future<void> _pay(Promotion p) async {
    final messenger = ScaffoldMessenger.of(context);
    final open = ref.read(urlOpenerProvider);
    try {
      final payment = await startPromotionPayment(ref, p.id);
      final url = payment.checkoutUrl;
      _paying = p.id;
      if (url == null || !await open(Uri.parse(url))) {
        _paying = null;
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.paymentPageFailed)));
      }
    } catch (e) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  Future<void> _check(String promotionId, {bool quiet = false}) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final payment = await checkPromotionPayment(ref, placeId, promotionId);
      final message = switch (payment?.status) {
        'paid' => l10n.paymentReceived,
        'pending' => quiet ? null : l10n.paymentNotReceived,
        null => quiet ? null : l10n.noTransactionYet,
        _ => l10n.paymentCancelledOrExpired,
      };
      if (message != null) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (e) {
      if (!quiet) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final promotions = ref.watch(placePromotionsProvider(placeId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.promotion)),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: Text(l10n.requestPromotion),
        onPressed: () => _request(context, ref),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(placePromotionsProvider(placeId).future),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.screenPadding,
            AppSpacing.screenPadding,
            96, // room for the FAB
          ),
          children: [
            const _Explainer(),
            const SizedBox(height: AppSpacing.lg),
            ...promotions.when(
              data: (items) => items.isEmpty
                  ? [
                      EmptyStateView(
                        icon: Icons.campaign_outlined,
                        title: l10n.noCampaigns,
                        message: l10n.noCampaignsHint,
                      ),
                    ]
                  : [
                      for (final p in items)
                        _PromotionTile(
                          placeId: placeId,
                          promotion: p,
                          onPay: () => _pay(p),
                          onCheck: () => _check(p.id),
                        ),
                    ],
              loading: () => const [
                SkeletonBox(height: 72),
                SizedBox(height: AppSpacing.sm),
                SkeletonBox(height: 72),
              ],
              error: (e, _) => [
                ErrorStateView(
                  message: friendlyError(e),
                  onRetry: () =>
                      ref.invalidate(placePromotionsProvider(placeId)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _request(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final picked = await showModalBottomSheet<(String, String)>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _RequestSheet(),
    );
    if (picked == null) return;
    try {
      await requestPromotion(
        ref,
        placeId,
        packageCode: picked.$1,
        startDate: picked.$2,
      );
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.promotionRequested)));
    } catch (e) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

class _Explainer extends StatelessWidget {
  const _Explainer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SponsoredLabel(),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.promotionExplainer, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.promotionPaymentExplainer,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _PromotionTile extends ConsumerWidget {
  const _PromotionTile({
    required this.placeId,
    required this.promotion,
    required this.onPay,
    required this.onCheck,
  });

  final String placeId;
  final Promotion promotion;
  final VoidCallback onPay;
  final VoidCallback onCheck;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final p = promotion;
    final cancellable = p.canCancel(toIsoDate(DateTime.now()));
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
                    p.package.name,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                RequestStatusChip(
                  status: p.status,
                  running: p.isRunning,
                  awaitingPayment: p.awaitingPayment,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${formatIsoDate(p.startDate)} – ${formatIsoDate(p.endDate)}'
              '${p.priceVnd > 0 ? ' · ${formatVnd(p.priceVnd)}' : ''}',
              style: theme.textTheme.bodySmall,
            ),
            if (p.paidAt != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.paidOn(formatDate(p.paidAt!.toLocal())),
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (p.awaitingPayment) ...[
              const SizedBox(height: AppSpacing.sm),
              FilledButton.icon(
                onPressed: onPay,
                icon: const Icon(Icons.qr_code_2),
                label: Text(l10n.payAmount(formatVnd(p.priceVnd))),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onCheck,
                  child: Text(l10n.alreadyPaidCheck),
                ),
              ),
            ],
            if (p.decisionNote != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.feedbackFromLocalGo2(p.decisionNote!)),
            ],
            if (cancellable)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => _cancel(context, ref),
                  child: Text(
                    p.isRunning ? l10n.stopCampaign : l10n.cancelRequest,
                  ),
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
        title: Text(
          promotion.isRunning ? l10n.stopCampaignQ : l10n.cancelPromotionQ,
        ),
        content: promotion.paidAt == null ? null : Text(l10n.noAutoRefund),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.no),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.agree),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await cancelPromotion(ref, placeId, promotion.id);
    } catch (e) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

/// Pick a package and a start date. Pops `(packageCode, startDate)`.
class _RequestSheet extends ConsumerStatefulWidget {
  const _RequestSheet();

  @override
  ConsumerState<_RequestSheet> createState() => _RequestSheetState();
}

class _RequestSheetState extends ConsumerState<_RequestSheet> {
  String? _code;
  DateTime _start = DateUtils.dateOnly(DateTime.now());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final packages = ref.watch(promotionPackagesProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        0,
        AppSpacing.screenPadding,
        AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.choosePackage, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          packages.when(
            data: (items) => Column(
              children: [
                for (final p in items)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      _code == p.code
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: _code == p.code ? theme.colorScheme.primary : null,
                    ),
                    title: Text(p.name),
                    subtitle: Text(
                      p.priceVnd > 0
                          ? l10n.packageDaysPrice(
                              p.durationDays,
                              formatVnd(p.priceVnd),
                            )
                          : l10n.packageDays(p.durationDays),
                    ),
                    selected: _code == p.code,
                    onTap: () => setState(() => _code = p.code),
                  ),
              ],
            ),
            loading: () => const SkeletonBox(height: 120),
            error: (e, _) => ErrorStateView(
              message: friendlyError(e),
              onRetry: () => ref.invalidate(promotionPackagesProvider),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_outlined),
            title: Text(l10n.startDate),
            subtitle: Text(formatDate(_start)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final today = DateUtils.dateOnly(DateTime.now());
              final picked = await showDatePicker(
                context: context,
                initialDate: _start,
                firstDate: today,
                lastDate: today.add(
                  const Duration(days: PromotionsScreen.maxLeadDays),
                ),
              );
              if (picked != null) setState(() => _start = picked);
            },
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton(
            onPressed: _code == null
                ? null
                : () => Navigator.pop(context, (_code!, toIsoDate(_start))),
            child: Text(l10n.sendRequest),
          ),
        ],
      ),
    );
  }
}
