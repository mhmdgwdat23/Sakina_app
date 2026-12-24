import 'package:geolocator/geolocator.dart';
import 'package:sakina/features/Location/domain/location_repo.dart';

class LocationPermmisionUseCase {
  LocationRepo _locationRepo;
  new({required this._locationRepo});

  Future<LocationPermission> requestLocationPermission() async {
    return await _locationRepo.requestPermission();
  }
}
