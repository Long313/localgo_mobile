import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../l10n/l10n.dart';
import '../theme/app_tokens.dart';

/// Where third-party (AdMob) ads may appear. Never inside reviews or the
/// review editor: ads stay separate from user content.
enum AdPlacement { feed, search }

/// AdMob configuration. Unit ids come from `--dart-define`; without them the
/// Google *test* units are used, which never pay out (fine for development).
class AdsConfig {
  const AdsConfig({required this.enabled, this.unitIds = const {}});

  /// Off in tests and when `ADS_ENABLED=false`; `main()` turns it on.
  final bool enabled;
  final Map<AdPlacement, String> unitIds;

  static const disabled = AdsConfig(enabled: false);

  /// Google's public test native-ad units.
  static const _testAndroid = 'ca-app-pub-3940256099942544/2247696110';
  static const _testIos = 'ca-app-pub-3940256099942544/3986624511';

  static AdsConfig fromEnvironment() {
    const on = bool.fromEnvironment('ADS_ENABLED', defaultValue: true);
    const feed = String.fromEnvironment('ADMOB_FEED_UNIT_ID');
    const search = String.fromEnvironment('ADMOB_SEARCH_UNIT_ID');
    final test = defaultTargetPlatform == TargetPlatform.iOS
        ? _testIos
        : _testAndroid;
    final mobile =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS);
    return AdsConfig(
      enabled: on && mobile,
      unitIds: {
        AdPlacement.feed: feed.isEmpty ? test : feed,
        AdPlacement.search: search.isEmpty ? test : search,
      },
    );
  }

  /// Starts the SDK (non-blocking for the UI). Returns the config to use.
  static Future<AdsConfig> initialize() async {
    final config = fromEnvironment();
    if (!config.enabled) return disabled;
    try {
      await MobileAds.instance.initialize();
      return config;
    } catch (e) {
      debugPrint('Ads unavailable: ${e.runtimeType}');
      return disabled;
    }
  }
}

/// Disabled by default (tests); overridden in `main()`.
final adsConfigProvider = Provider<AdsConfig>((ref) => AdsConfig.disabled);

/// Ad in a list: "Quảng cáo" label + native template. Takes no space until an
/// ad loaded, and collapses when none is available.
class NativeAdSlot extends ConsumerStatefulWidget {
  const NativeAdSlot({super.key, required this.placement});

  final AdPlacement placement;

  @override
  ConsumerState<NativeAdSlot> createState() => _NativeAdSlotState();
}

class _NativeAdSlotState extends ConsumerState<NativeAdSlot>
    with AutomaticKeepAliveClientMixin {
  NativeAd? _ad;
  bool _loaded = false;

  @override
  bool get wantKeepAlive => _loaded; // don't reload when scrolled back

  TemplateType get _template => widget.placement == AdPlacement.feed
      ? TemplateType.medium
      : TemplateType.small;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_ad != null) return;
    final config = ref.read(adsConfigProvider);
    final unit = config.unitIds[widget.placement];
    if (!config.enabled || unit == null) return;
    final scheme = Theme.of(context).colorScheme;
    _ad = NativeAd(
      adUnitId: unit,
      request: const AdRequest(),
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: _template,
        mainBackgroundColor: scheme.surface,
        cornerRadius: 12,
        callToActionTextStyle: NativeTemplateTextStyle(
          textColor: scheme.onPrimary,
          backgroundColor: scheme.primary,
        ),
      ),
      listener: NativeAdListener(
        onAdLoaded: (_) {
          if (!mounted) return;
          setState(() => _loaded = true);
          updateKeepAlive();
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          if (mounted) setState(() => _ad = null);
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final ad = _ad;
    if (ad == null || !_loaded) return const SizedBox.shrink();
    final medium = _template == TemplateType.medium;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AdLabel(),
        const SizedBox(height: AppSpacing.xs),
        ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: medium ? 320 : 90,
            maxHeight: medium ? 400 : 120,
          ),
          child: AdWidget(ad: ad),
        ),
      ],
    );
  }
}

/// "Quảng cáo" marker shown above every third-party ad.
class AdLabel extends StatelessWidget {
  const AdLabel({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.outline;
    return Semantics(
      label: l10n.adLabel,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: AppRadius.chip,
          border: Border.all(color: color),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xxs,
          ),
          child: ExcludeSemantics(
            child: Text(
              l10n.adLabel,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: color),
            ),
          ),
        ),
      ),
    );
  }
}

/// Positions of ads in a list: after item [first], then every [every] items.
bool adAfter(int index, {required int first, required int every}) =>
    index >= first && (index - first) % every == 0;
