import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'flutter_map_view.dart';
import 'geo.dart';

/// A marker to draw. [iconKey] is a category icon key (see category_icon.dart).
class AppMapMarker {
  const AppMapMarker({
    required this.id,
    required this.point,
    required this.label,
    required this.iconKey,
  });

  final String id;
  final GeoPoint point;
  final String label;
  final String iconKey;
}

/// Imperative camera control (move to a city, to the user's location…).
class AppMapController extends ChangeNotifier {
  GeoPoint? _target;
  double? _zoom;

  GeoPoint? get target => _target;
  double? get zoom => _zoom;

  void moveTo(GeoPoint target, {double zoom = 14}) {
    _target = target;
    _zoom = zoom;
    notifyListeners();
  }
}

/// Everything a map implementation needs. Features build this; they never
/// touch the map SDK directly.
class AppMapConfig {
  const AppMapConfig({
    required this.initialCenter,
    this.initialZoom = 13,
    this.markers = const [],
    this.selectedMarkerId,
    this.userLocation,
    this.onBoundsChanged,
    this.onMarkerTap,
    this.onMapTap,
    this.controller,
    this.interactive = true,
    this.markerIcon,
  });

  final GeoPoint initialCenter;
  final double initialZoom;
  final List<AppMapMarker> markers;
  final String? selectedMarkerId;
  final GeoPoint? userLocation;

  /// Called (debounced) when the camera settles, and once initially.
  final ValueChanged<GeoBounds>? onBoundsChanged;
  final ValueChanged<String>? onMarkerTap;
  final VoidCallback? onMapTap;
  final AppMapController? controller;
  final bool interactive;

  /// Maps a marker's icon key to an icon (provided by the feature layer).
  final IconData Function(String iconKey)? markerIcon;
}

typedef AppMapBuilder = Widget Function(AppMapConfig config);

/// The map implementation in use. Override in tests, or swap provider here.
final appMapBuilderProvider = Provider<AppMapBuilder>(
  (ref) =>
      (config) => FlutterMapView(config: config),
);
