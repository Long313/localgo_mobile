import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/l10n.dart';
import '../config/app_config.dart';
import '../theme/app_tokens.dart';
import 'app_map.dart';
import 'geo.dart';

/// flutter_map implementation of [AppMapConfig]. The only file that imports
/// the map SDK; tile URL/attribution come from [AppConfig] (--dart-define).
class FlutterMapView extends ConsumerStatefulWidget {
  const FlutterMapView({super.key, required this.config});

  final AppMapConfig config;

  @override
  ConsumerState<FlutterMapView> createState() => _FlutterMapViewState();
}

class _FlutterMapViewState extends ConsumerState<FlutterMapView> {
  final _map = MapController();
  Timer? _debounce;
  bool _ready = false;

  AppMapConfig get c => widget.config;

  @override
  void initState() {
    super.initState();
    c.controller?.addListener(_onControllerMove);
  }

  @override
  void didUpdateWidget(FlutterMapView old) {
    super.didUpdateWidget(old);
    if (old.config.controller != c.controller) {
      old.config.controller?.removeListener(_onControllerMove);
      c.controller?.addListener(_onControllerMove);
    }
  }

  @override
  void dispose() {
    c.controller?.removeListener(_onControllerMove);
    _debounce?.cancel();
    _map.dispose();
    super.dispose();
  }

  void _onControllerMove() {
    final t = c.controller?.target;
    if (t == null || !_ready) return;
    _map.move(LatLng(t.lat, t.lng), c.controller?.zoom ?? _map.camera.zoom);
    _emitBounds();
  }

  void _emitBounds() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      final b = _map.camera.visibleBounds;
      c.onBoundsChanged?.call(
        GeoBounds(north: b.north, south: b.south, east: b.east, west: b.west),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final scheme = Theme.of(context).colorScheme;
    return FlutterMap(
      mapController: _map,
      options: MapOptions(
        initialCenter: LatLng(c.initialCenter.lat, c.initialCenter.lng),
        initialZoom: c.initialZoom,
        minZoom: 3,
        maxZoom: 18,
        interactionOptions: InteractionOptions(
          flags: c.interactive
              ? InteractiveFlag.all & ~InteractiveFlag.rotate
              : InteractiveFlag.none,
        ),
        onMapReady: () {
          _ready = true;
          _emitBounds();
        },
        onMapEvent: (event) {
          if (event is MapEventMoveEnd ||
              event is MapEventFlingAnimationEnd ||
              event is MapEventDoubleTapZoomEnd ||
              event is MapEventScrollWheelZoom) {
            _emitBounds();
          }
        },
        onTap: (_, _) => c.onMapTap?.call(),
      ),
      children: [
        TileLayer(
          urlTemplate: config.mapTileUrl,
          userAgentPackageName: 'com.xuanlong.localgo',
          maxNativeZoom: 19,
        ),
        MarkerLayer(
          markers: [
            for (final m in c.markers)
              Marker(
                point: LatLng(m.point.lat, m.point.lng),
                width: 44,
                height: 44,
                child: _MarkerPin(
                  marker: m,
                  selected: m.id == c.selectedMarkerId,
                  icon: c.markerIcon?.call(m.iconKey) ?? Icons.place,
                  onTap: () => c.onMarkerTap?.call(m.id),
                ),
              ),
            if (c.userLocation case final u?)
              Marker(
                point: LatLng(u.lat, u.lng),
                width: 22,
                height: 22,
                child: Semantics(
                  label: l10n.mapYourLocation,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: const [
                        BoxShadow(blurRadius: 4, color: Colors.black26),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        RichAttributionWidget(
          alignment: AttributionAlignment.bottomLeft,
          attributions: [
            TextSourceAttribution(
              config.mapAttribution,
              onTap: () => launchUrl(
                Uri.parse('https://www.openstreetmap.org/copyright'),
                mode: LaunchMode.externalApplication,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MarkerPin extends StatelessWidget {
  const _MarkerPin({
    required this.marker,
    required this.selected,
    required this.icon,
    required this.onTap,
  });

  final AppMapMarker marker;
  final bool selected;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: marker.label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          scale: selected ? 1.2 : 1,
          duration: const Duration(milliseconds: 150),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: selected ? AppColors.secondary : scheme.primary,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: const [
                BoxShadow(blurRadius: 4, color: Colors.black26),
              ],
            ),
            child: Center(child: Icon(icon, color: Colors.white, size: 20)),
          ),
        ),
      ),
    );
  }
}
