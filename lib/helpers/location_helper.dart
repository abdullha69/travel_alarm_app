import 'package:geolocator/geolocator.dart';

class LocationHelper {
  static Future<bool> isServiceEnabled() => Geolocator.isLocationServiceEnabled();
  static Future<LocationPermission> checkPermission() => Geolocator.checkPermission();
  static Future<LocationPermission> requestPermission() => Geolocator.requestPermission();

  static Future<Position> getCurrentPosition() {
    return Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  }

  static Future<bool> openAppSettings() => Geolocator.openAppSettings();
  static Future<bool> openLocationSettings() => Geolocator.openLocationSettings();
}
