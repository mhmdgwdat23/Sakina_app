import 'package:geolocator/geolocator.dart';
import 'package:sakina/features/Location/domain/location_repo.dart';

class LocationRepoImpl implements LocationRepo {
  @override
  Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }

  @override
  Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }

  @override
  Future<bool> checkserviceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  @override
  Future<Position> getCurrentPosition() async {
    return await Geolocator.getCurrentPosition();
  }

  @override
  Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

  // Future<bool> requestLocationPermission() async {
  //   // Check current permission status
  //   LocationPermission permission = await Geolocator.checkPermission();

  //   // If permission is denied, request it
  //   if (permission == LocationPermission.denied) {
  //     permission =
  //   }

  //   // Check permission result
  //   if (permission == LocationPermission.denied ||
  //       permission == LocationPermission.deniedForever) {
  //     return false;
  //   }

  //   return true;
  // }
}
