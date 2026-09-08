import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

/// Location result containing coordinates and reverse-geocoded address.
class CivicLocation {
  final double latitude;
  final double longitude;
  final String address;
  final String? city;
  final String? state;
  final bool isDefaultFallback;

  const CivicLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
    this.city,
    this.state,
    this.isDefaultFallback = false,
  });

  /// Default fallback location (Jaipur City Center) when GPS is unavailable
  static const CivicLocation defaultFallback = CivicLocation(
    latitude: 26.9124,
    longitude: 75.7873,
    address: 'M.I. Road, Jaipur, Rajasthan',
    city: 'Jaipur',
    state: 'Rajasthan',
    isDefaultFallback: true,
  );
}

/// Service handling GPS hardware, permission checks, and reverse-geocoding.
class LocationService {
  /// Checks if location permissions are granted, requests them if necessary.
  Future<bool> handlePermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  /// Gets current device position with fallback handling.
  Future<CivicLocation> getCurrentLocation() async {
    try {
      final hasPermission = await handlePermission();
      if (!hasPermission) {
        return CivicLocation.defaultFallback;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 8),
        ),
      );

      final address = await getAddressFromCoordinates(position.latitude, position.longitude);

      return CivicLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
        isDefaultFallback: false,
      );
    } catch (_) {
      // Return fallback without crashing
      return CivicLocation.defaultFallback;
    }
  }

  /// Reverse geocodes latitude and longitude into a readable street address.
  Future<String> getAddressFromCoordinates(double latitude, double longitude) async {
    try {
      final placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final segments = <String>[];

        if (place.street != null && place.street!.isNotEmpty && !place.street!.contains('+')) {
          segments.add(place.street!);
        } else if (place.name != null && place.name!.isNotEmpty && !place.name!.contains('+')) {
          segments.add(place.name!);
        }

        if (place.subLocality != null && place.subLocality!.isNotEmpty) {
          segments.add(place.subLocality!);
        }

        if (place.locality != null && place.locality!.isNotEmpty) {
          segments.add(place.locality!);
        }

        if (place.administrativeArea != null && place.administrativeArea!.isNotEmpty) {
          segments.add(place.administrativeArea!);
        }

        if (segments.isNotEmpty) {
          return segments.join(', ');
        }
      }
      return 'Location: ${latitude.toStringAsFixed(4)}, ${longitude.toStringAsFixed(4)}';
    } catch (_) {
      // Offline fallback: coordinates saved
      return 'Location: ${latitude.toStringAsFixed(4)}, ${longitude.toStringAsFixed(4)}';
    }
  }
}
