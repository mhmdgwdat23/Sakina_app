import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/features/Location/domain/location_repo.dart';

class LocationRepoImpl implements LocationRepo {
  final Geocoding _geocoding = Geocoding();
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
  Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

  @override
  openSettingsApp() async {
    await Geolocator.openAppSettings();
  }

  @override
  Future<Position> getCurrentLocation() async {
    var currentLocation = await Geolocator.getCurrentPosition();

    return currentLocation;
  }

  @override
  getDetailsofCurrentLocation({
    required double longitude,
    required double latitude,
  }) async {
    var cityPlacemnt = await _geocoding.placemarkFromCoordinates(
      latitude,
      longitude,
      locale: Locale("ar"),
    );
    print(cityPlacemnt[0].country);
    print(cityPlacemnt[2].country);
    print(cityPlacemnt[3].country);
    print(cityPlacemnt[4].country);
    print(cityPlacemnt[1].country);

    //return CityLocatedModel.fromjsonlocation(json)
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
