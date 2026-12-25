import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/permissions/permission_service.dart';
import 'package:travluv/shared/models/geo_point.dart';

part 'location_service.g.dart';

class LocationService {
  const LocationService(this._permissions);

  final PermissionService _permissions;

  /// Asks for permission if needed, so call it only from a user action.
  Future<GeoPoint> current() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const AppFailure.locationDisabled();
    }
    await _permissions.require(Permission.locationWhenInUse);
    try {
      final position = await Geolocator.getCurrentPosition(
        // City-block precision is enough to find stays and saves battery.
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return GeoPoint(position.latitude, position.longitude);
    } on Object catch (error) {
      final last = await Geolocator.getLastKnownPosition();
      if (last != null) return GeoPoint(last.latitude, last.longitude);
      throw AppFailure.unexpected(error);
    }
  }

  Future<String?> cityName(GeoPoint point) async {
    try {
      final places = await Geocoding().placemarkFromCoordinates(
        point.latitude,
        point.longitude,
      );
      return places.firstOrNull?.locality;
    } on Object {
      // The label is decorative; callers fall back to "Current location".
      return null;
    }
  }
}

@Riverpod(keepAlive: true)
LocationService locationService(Ref ref) =>
    LocationService(ref.watch(permissionServiceProvider));
