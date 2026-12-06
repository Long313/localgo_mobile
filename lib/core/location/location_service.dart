import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../map/geo.dart';

enum LocationStatus { granted, denied, deniedForever, serviceDisabled }

class LocationResult {
  const LocationResult(this.status, [this.position]);

  final LocationStatus status;
  final GeoPoint? position;
}

/// Device location. Permission is requested ONLY by [locate], which features
/// call when the user explicitly asks for something location-based.
abstract class LocationService {
  /// Current position if permission was already granted earlier; never prompts.
  Future<GeoPoint?> lastKnownIfPermitted();

  /// Asks for permission if needed, then returns the current position.
  Future<LocationResult> locate();

  /// Opens the OS app settings (after "denied forever").
  Future<void> openSettings();
}

class GeolocatorLocationService implements LocationService {
  @override
  Future<GeoPoint?> lastKnownIfPermitted() async {
    final p = await Geolocator.checkPermission();
    if (p != LocationPermission.always && p != LocationPermission.whileInUse) {
      return null;
    }
    if (!await Geolocator.isLocationServiceEnabled()) return null;
    final pos =
        await Geolocator.getLastKnownPosition() ??
        await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.medium,
            timeLimit: Duration(seconds: 8),
          ),
        );
    return GeoPoint(pos.latitude, pos.longitude);
  }

  @override
  Future<LocationResult> locate() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return const LocationResult(LocationStatus.serviceDisabled);
    }
    var p = await Geolocator.checkPermission();
    if (p == LocationPermission.denied) {
      p = await Geolocator.requestPermission();
    }
    if (p == LocationPermission.deniedForever) {
      return const LocationResult(LocationStatus.deniedForever);
    }
    if (p == LocationPermission.denied ||
        p == LocationPermission.unableToDetermine) {
      return const LocationResult(LocationStatus.denied);
    }
    final pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 15),
      ),
    );
    return LocationResult(
      LocationStatus.granted,
      GeoPoint(pos.latitude, pos.longitude),
    );
  }

  @override
  Future<void> openSettings() => Geolocator.openAppSettings();
}

final locationServiceProvider = Provider<LocationService>(
  (ref) => GeolocatorLocationService(),
);

/// The user's position once known in this session (null until located).
class UserLocationController extends Notifier<GeoPoint?> {
  @override
  GeoPoint? build() => null;

  /// Silent: uses the position only if permission was granted before.
  Future<void> refreshIfPermitted() async {
    try {
      final p = await ref.read(locationServiceProvider).lastKnownIfPermitted();
      if (p != null) state = p;
    } catch (_) {
      // Location is optional; ignore failures.
    }
  }

  /// Explicit request (may show the OS permission dialog).
  Future<LocationResult> locate() async {
    final r = await ref.read(locationServiceProvider).locate();
    if (r.position != null) state = r.position;
    return r;
  }
}

final userLocationProvider =
    NotifierProvider<UserLocationController, GeoPoint?>(
      UserLocationController.new,
    );
